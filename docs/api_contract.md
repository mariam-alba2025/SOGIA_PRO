\[25-12-2026 6:41] grey ocean: # SUQYA — API Contract (Draft v1.0.0)



Status: DRAFT — pending review by ESP32 firmware team.

Schema version: 1.0.0



\## 0. مبادئ عامة



\- الطوابع الزمنية ISO 8601 UTC (2026-12-25T10:15:30Z).

\- كل رسالة تحمل schema\_version.

\- value: null تعني "قيمة مفقودة" — ليست صفراً. quality يوضّح السبب.

\- quality: ok | suspect | missing.

\- command\_id = UUID v4. إعادة إرسال نفس command\_id مسموحة (retry).

\- تنفيذ نفس command\_id مرتين على ESP32 مرفوض.



\## 1. حالات التحكم (Enums)



AutoPolicy:      active | suspendedByUser | suspendedByManual | blockedBySafety

ManualOverride:  none | running | stoppedByUser

GlobalEmergency: normal | active

PumpState:       running | stopped | unknown

ValveState:      open | closed | unknown

CommandStatus:   sent | accepted | rejected | executed | failed | expired

Severity:        critical | warning | info

ReviewStatus:    notReviewed | reviewed

ResolveStatus:   unresolved | resolved

SensorType:      soil\_moisture | ec | flow | tank\_level | battery | pump\_current



\## 2. REST Endpoints



\### Auth (public)

POST /auth/login            { email, password, device\_id, device\_name }

&nbsp; → 200 { access\_token, refresh\_token, expires\_in, user }

&nbsp; → 401

POST /auth/register         { name, email, password, accept\_terms }

&nbsp; → 201 { user\_id, email\_verification\_required }

&nbsp; → 409

POST /auth/refresh          { refresh\_token }

&nbsp; → 200 { access\_token, expires\_in }

POST /auth/forgot-password  { email }

&nbsp; → 202

POST /auth/reset-password   { token, new\_password }

&nbsp; → 204



\### Auth (protected — Authorization: Bearer <access\_token>)

GET   /profile              → 200 { id, name, email, email\_verified }

PATCH /profile              { name?, email?, current\_password }

&nbsp; → 200 { id, name, email }

POST  /device/bind          { device\_id, device\_name }

&nbsp; → 200 | 409

DELETE /device/bind         → 204



\### Farm

GET   /farm                 → 200 { farm\_id, name, location, zones\_count }

GET   /zones                → 200 \[ZoneDto]

PATCH /zones/{zone\_id}      { display\_name?, moisture\_start?, moisture\_stop?, command\_id }

&nbsp; → 200 | 202

GET   /zones/{zone\_id}/telemetry?from=\&to=\&sensor=

&nbsp; → 200 { items: \[TelemetrySample] }



\### Alerts

GET   /alerts?severity=\&zone=\&from=\&to=

&nbsp; → 200 { items: \[AlertDto] }

PATCH /alerts/{id}/review   { resolution: "reviewed"|"resolved", note? }

&nbsp; → 200



\### Controls

POST /controls/commands

&nbsp; { command\_id, type, zone\_id?, payload?, created\_at, expires\_at }

&nbsp; → 202 { command\_id, status: "sent" }

GET  /controls/commands/{command\_id}

&nbsp; → 200 { command\_id, status, reason?, acked\_at? }



\### Reports

GET /reports/summary?period=week|month

&nbsp; → 200 { moisture: {...}, ec: {...}, flow: {...}, zones\_compare: \[...], alerts: {...} }



\## 3. Command Types



\- start\_irrigation       (zone\_id required)

\- stop\_irrigation        (zone\_id required)

\- resume\_auto            (zone\_id required)

\- set\_moisture\_thresholds (zone\_id required; payload { start, stop })

\- emergency\_stop         (global — zone\_id=null)

\- emergency\_resume       (global — zone\_id=null)



\## 4. DTOs



\### User

{ id, name, email, email\_verified }



\### ZoneDto

{

&nbsp; zone\_id, display\_name, moisture\_start, moisture\_stop,

&nbsp; mode, valve\_state, pump\_state, last\_reading\_at

}



\### AlertDto

{

&nbsp; id, code, severity, zone\_id?, title, description, cause?,

&nbsp; suggested\_action, created\_at, last\_seen\_at, repeat\_count,

&nbsp; review\_status, resolve\_status

}



\### TelemetrySample

{ zone\_id, sensor\_type, value|null, unit, quality, ts }



\## 5. WebSocket



Path: /ws/live

Message shape:

{ type, message\_id, timestamp, payload, schema\_version }



Types: telemetry | device\_status | alert\_updated | command\_status



\## 6. MQTT (اقتراح — بانتظار اعتماد فريق العتاد)



farm/{farmId}/device/{deviceId}/telemetry    QoS 1, retain=false

farm/{farmId}/device/{deviceId}/status       QoS 1, retain=true

farm/{farmId}/device/{deviceId}/commands     QoS 1, retain=false

farm/{farmId}/device/{deviceId}/acks         QoS 1, retain=false



ACL: username=deviceId, allowed topics = farm/{farmId}/device/{deviceId}/#



\## 7. TBD (بانتظار فريق العتاد)

\[25-12-2026 6:41] grey ocean: - units لكل حساس

\- farmId / deviceId الفعليان

\- عناوين الاتصال المحلي

\- آلية external\_switch\_active

\- قيم المعايرة (حدود الخزان، EC، التدفق)

\- schema\_version النهائي

