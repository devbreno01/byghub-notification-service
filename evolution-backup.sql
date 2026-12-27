--
-- PostgreSQL database dump
--

\restrict Kps8aUVixxDfjtgTAHlkJF7IhZYkSeggxBhKfFTdvSE5OR2GZKYgr18osqgPlfK

-- Dumped from database version 15.18 (Debian 15.18-1.pgdg13+1)
-- Dumped by pg_dump version 15.18 (Debian 15.18-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: DeviceMessage; Type: TYPE; Schema: public; Owner: evolution
--

CREATE TYPE public."DeviceMessage" AS ENUM (
    'ios',
    'android',
    'web',
    'unknown',
    'desktop'
);


ALTER TYPE public."DeviceMessage" OWNER TO evolution;

--
-- Name: DifyBotType; Type: TYPE; Schema: public; Owner: evolution
--

CREATE TYPE public."DifyBotType" AS ENUM (
    'chatBot',
    'textGenerator',
    'agent',
    'workflow'
);


ALTER TYPE public."DifyBotType" OWNER TO evolution;

--
-- Name: InstanceConnectionStatus; Type: TYPE; Schema: public; Owner: evolution
--

CREATE TYPE public."InstanceConnectionStatus" AS ENUM (
    'open',
    'close',
    'connecting'
);


ALTER TYPE public."InstanceConnectionStatus" OWNER TO evolution;

--
-- Name: OpenaiBotType; Type: TYPE; Schema: public; Owner: evolution
--

CREATE TYPE public."OpenaiBotType" AS ENUM (
    'assistant',
    'chatCompletion'
);


ALTER TYPE public."OpenaiBotType" OWNER TO evolution;

--
-- Name: SessionStatus; Type: TYPE; Schema: public; Owner: evolution
--

CREATE TYPE public."SessionStatus" AS ENUM (
    'opened',
    'closed',
    'paused'
);


ALTER TYPE public."SessionStatus" OWNER TO evolution;

--
-- Name: TriggerOperator; Type: TYPE; Schema: public; Owner: evolution
--

CREATE TYPE public."TriggerOperator" AS ENUM (
    'contains',
    'equals',
    'startsWith',
    'endsWith',
    'regex'
);


ALTER TYPE public."TriggerOperator" OWNER TO evolution;

--
-- Name: TriggerType; Type: TYPE; Schema: public; Owner: evolution
--

CREATE TYPE public."TriggerType" AS ENUM (
    'all',
    'keyword',
    'none',
    'advanced'
);


ALTER TYPE public."TriggerType" OWNER TO evolution;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Chat; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Chat" (
    id text NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    labels jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone,
    "instanceId" text NOT NULL,
    name character varying(100)
);


ALTER TABLE public."Chat" OWNER TO evolution;

--
-- Name: Chatwoot; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Chatwoot" (
    id text NOT NULL,
    enabled boolean DEFAULT true,
    "accountId" character varying(100),
    token character varying(100),
    url character varying(500),
    "nameInbox" character varying(100),
    "signMsg" boolean DEFAULT false,
    "signDelimiter" character varying(100),
    number character varying(100),
    "reopenConversation" boolean DEFAULT false,
    "conversationPending" boolean DEFAULT false,
    "mergeBrazilContacts" boolean DEFAULT false,
    "importContacts" boolean DEFAULT false,
    "importMessages" boolean DEFAULT false,
    "daysLimitImportMessages" integer,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    logo character varying(500),
    organization character varying(100),
    "ignoreJids" jsonb
);


ALTER TABLE public."Chatwoot" OWNER TO evolution;

--
-- Name: Contact; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Contact" (
    id text NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    "pushName" character varying(100),
    "profilePicUrl" character varying(500),
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Contact" OWNER TO evolution;

--
-- Name: Dify; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Dify" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    "botType" public."DifyBotType" NOT NULL,
    "apiUrl" character varying(255),
    "apiKey" character varying(255),
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "triggerType" public."TriggerType",
    "triggerOperator" public."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    description character varying(255)
);


ALTER TABLE public."Dify" OWNER TO evolution;

--
-- Name: DifySetting; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."DifySetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "difyIdFallback" character varying(100),
    "instanceId" text NOT NULL
);


ALTER TABLE public."DifySetting" OWNER TO evolution;

--
-- Name: EvolutionBot; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."EvolutionBot" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    description character varying(255),
    "apiUrl" character varying(255),
    "apiKey" character varying(255),
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "triggerType" public."TriggerType",
    "triggerOperator" public."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."EvolutionBot" OWNER TO evolution;

--
-- Name: EvolutionBotSetting; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."EvolutionBotSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "botIdFallback" character varying(100),
    "instanceId" text NOT NULL
);


ALTER TABLE public."EvolutionBotSetting" OWNER TO evolution;

--
-- Name: Flowise; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Flowise" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    description character varying(255),
    "apiUrl" character varying(255),
    "apiKey" character varying(255),
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "triggerType" public."TriggerType",
    "triggerOperator" public."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Flowise" OWNER TO evolution;

--
-- Name: FlowiseSetting; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."FlowiseSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "flowiseIdFallback" character varying(100),
    "instanceId" text NOT NULL
);


ALTER TABLE public."FlowiseSetting" OWNER TO evolution;

--
-- Name: Instance; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Instance" (
    id text NOT NULL,
    name character varying(255) NOT NULL,
    "connectionStatus" public."InstanceConnectionStatus" DEFAULT 'open'::public."InstanceConnectionStatus" NOT NULL,
    "ownerJid" character varying(100),
    "profilePicUrl" character varying(500),
    integration character varying(100),
    number character varying(100),
    token character varying(255),
    "clientName" character varying(100),
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone,
    "profileName" character varying(100),
    "businessId" character varying(100),
    "disconnectionAt" timestamp without time zone,
    "disconnectionObject" jsonb,
    "disconnectionReasonCode" integer
);


ALTER TABLE public."Instance" OWNER TO evolution;

--
-- Name: IntegrationSession; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."IntegrationSession" (
    id text NOT NULL,
    "sessionId" character varying(255) NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    "pushName" text,
    status public."SessionStatus" NOT NULL,
    "awaitUser" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    parameters jsonb,
    context jsonb,
    "botId" text,
    type character varying(100)
);


ALTER TABLE public."IntegrationSession" OWNER TO evolution;

--
-- Name: IsOnWhatsapp; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."IsOnWhatsapp" (
    id text NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    "jidOptions" text NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);


ALTER TABLE public."IsOnWhatsapp" OWNER TO evolution;

--
-- Name: Label; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Label" (
    id text NOT NULL,
    "labelId" character varying(100),
    name character varying(100) NOT NULL,
    color character varying(100) NOT NULL,
    "predefinedId" character varying(100),
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Label" OWNER TO evolution;

--
-- Name: Media; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Media" (
    id text NOT NULL,
    "fileName" character varying(500) NOT NULL,
    type character varying(100) NOT NULL,
    mimetype character varying(100) NOT NULL,
    "createdAt" date DEFAULT CURRENT_TIMESTAMP,
    "messageId" text NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Media" OWNER TO evolution;

--
-- Name: Message; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Message" (
    id text NOT NULL,
    key jsonb NOT NULL,
    "pushName" character varying(100),
    participant character varying(100),
    "messageType" character varying(100) NOT NULL,
    message jsonb NOT NULL,
    "contextInfo" jsonb,
    source public."DeviceMessage" NOT NULL,
    "messageTimestamp" integer NOT NULL,
    "chatwootMessageId" integer,
    "chatwootInboxId" integer,
    "chatwootConversationId" integer,
    "chatwootContactInboxSourceId" character varying(100),
    "chatwootIsRead" boolean,
    "instanceId" text NOT NULL,
    "webhookUrl" character varying(500),
    "sessionId" text
);


ALTER TABLE public."Message" OWNER TO evolution;

--
-- Name: MessageUpdate; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."MessageUpdate" (
    id text NOT NULL,
    "keyId" character varying(100) NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    "fromMe" boolean NOT NULL,
    participant character varying(100),
    "pollUpdates" jsonb,
    status character varying(30) NOT NULL,
    "messageId" text NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."MessageUpdate" OWNER TO evolution;

--
-- Name: OpenaiBot; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."OpenaiBot" (
    id text NOT NULL,
    "assistantId" character varying(255),
    model character varying(100),
    "systemMessages" jsonb,
    "assistantMessages" jsonb,
    "userMessages" jsonb,
    "maxTokens" integer,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "triggerType" public."TriggerType",
    "triggerOperator" public."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "openaiCredsId" text NOT NULL,
    "instanceId" text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    "botType" public."OpenaiBotType" NOT NULL,
    description character varying(255),
    "functionUrl" character varying(500)
);


ALTER TABLE public."OpenaiBot" OWNER TO evolution;

--
-- Name: OpenaiCreds; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."OpenaiCreds" (
    id text NOT NULL,
    "apiKey" character varying(255),
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    name character varying(255)
);


ALTER TABLE public."OpenaiCreds" OWNER TO evolution;

--
-- Name: OpenaiSetting; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."OpenaiSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "openaiCredsId" text NOT NULL,
    "openaiIdFallback" character varying(100),
    "instanceId" text NOT NULL,
    "speechToText" boolean DEFAULT false
);


ALTER TABLE public."OpenaiSetting" OWNER TO evolution;

--
-- Name: Proxy; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Proxy" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    host character varying(100) NOT NULL,
    port character varying(100) NOT NULL,
    protocol character varying(100) NOT NULL,
    username character varying(100) NOT NULL,
    password character varying(100) NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Proxy" OWNER TO evolution;

--
-- Name: Rabbitmq; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Rabbitmq" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Rabbitmq" OWNER TO evolution;

--
-- Name: Session; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Session" (
    id text NOT NULL,
    "sessionId" text NOT NULL,
    creds text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Session" OWNER TO evolution;

--
-- Name: Setting; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Setting" (
    id text NOT NULL,
    "rejectCall" boolean DEFAULT false NOT NULL,
    "msgCall" character varying(100),
    "groupsIgnore" boolean DEFAULT false NOT NULL,
    "alwaysOnline" boolean DEFAULT false NOT NULL,
    "readMessages" boolean DEFAULT false NOT NULL,
    "readStatus" boolean DEFAULT false NOT NULL,
    "syncFullHistory" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Setting" OWNER TO evolution;

--
-- Name: Sqs; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Sqs" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Sqs" OWNER TO evolution;

--
-- Name: Template; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Template" (
    id text NOT NULL,
    "templateId" character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    template jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    "webhookUrl" character varying(500)
);


ALTER TABLE public."Template" OWNER TO evolution;

--
-- Name: Typebot; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Typebot" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    url character varying(500) NOT NULL,
    typebot character varying(100) NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone,
    "triggerType" public."TriggerType",
    "triggerOperator" public."TriggerOperator",
    "triggerValue" text,
    "instanceId" text NOT NULL,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    description character varying(255)
);


ALTER TABLE public."Typebot" OWNER TO evolution;

--
-- Name: TypebotSetting; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."TypebotSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    "debounceTime" integer,
    "typebotIdFallback" character varying(100),
    "ignoreJids" jsonb
);


ALTER TABLE public."TypebotSetting" OWNER TO evolution;

--
-- Name: Webhook; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Webhook" (
    id text NOT NULL,
    url character varying(500) NOT NULL,
    enabled boolean DEFAULT true,
    events jsonb,
    "webhookByEvents" boolean DEFAULT false,
    "webhookBase64" boolean DEFAULT false,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    headers jsonb
);


ALTER TABLE public."Webhook" OWNER TO evolution;

--
-- Name: Websocket; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public."Websocket" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE public."Websocket" OWNER TO evolution;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: evolution
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO evolution;

--
-- Data for Name: Chat; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Chat" (id, "remoteJid", labels, "createdAt", "updatedAt", "instanceId", name) FROM stdin;
\.


--
-- Data for Name: Chatwoot; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Chatwoot" (id, enabled, "accountId", token, url, "nameInbox", "signMsg", "signDelimiter", number, "reopenConversation", "conversationPending", "mergeBrazilContacts", "importContacts", "importMessages", "daysLimitImportMessages", "createdAt", "updatedAt", "instanceId", logo, organization, "ignoreJids") FROM stdin;
\.


--
-- Data for Name: Contact; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Contact" (id, "remoteJid", "pushName", "profilePicUrl", "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Dify; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Dify" (id, enabled, "botType", "apiUrl", "apiKey", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "instanceId", description) FROM stdin;
\.


--
-- Data for Name: DifySetting; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."DifySetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "createdAt", "updatedAt", "difyIdFallback", "instanceId") FROM stdin;
\.


--
-- Data for Name: EvolutionBot; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."EvolutionBot" (id, enabled, description, "apiUrl", "apiKey", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: EvolutionBotSetting; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."EvolutionBotSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "createdAt", "updatedAt", "botIdFallback", "instanceId") FROM stdin;
\.


--
-- Data for Name: Flowise; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Flowise" (id, enabled, description, "apiUrl", "apiKey", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: FlowiseSetting; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."FlowiseSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "createdAt", "updatedAt", "flowiseIdFallback", "instanceId") FROM stdin;
\.


--
-- Data for Name: Instance; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Instance" (id, name, "connectionStatus", "ownerJid", "profilePicUrl", integration, number, token, "clientName", "createdAt", "updatedAt", "profileName", "businessId", "disconnectionAt", "disconnectionObject", "disconnectionReasonCode") FROM stdin;
f70f35b5-e5d0-4005-95cc-eb6e07524c96	byghub	close	\N	\N	WHATSAPP-BAILEYS	\N	9EDF0197-1287-4258-A7D1-768D78296D52	evolution_exchange	2026-12-26 16:09:35.594	2026-12-26 16:09:35.594	\N	\N	\N	\N	\N
\.


--
-- Data for Name: IntegrationSession; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."IntegrationSession" (id, "sessionId", "remoteJid", "pushName", status, "awaitUser", "createdAt", "updatedAt", "instanceId", parameters, context, "botId", type) FROM stdin;
\.


--
-- Data for Name: IsOnWhatsapp; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."IsOnWhatsapp" (id, "remoteJid", "jidOptions", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: Label; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Label" (id, "labelId", name, color, "predefinedId", "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Media; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Media" (id, "fileName", type, mimetype, "createdAt", "messageId", "instanceId") FROM stdin;
\.


--
-- Data for Name: Message; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Message" (id, key, "pushName", participant, "messageType", message, "contextInfo", source, "messageTimestamp", "chatwootMessageId", "chatwootInboxId", "chatwootConversationId", "chatwootContactInboxSourceId", "chatwootIsRead", "instanceId", "webhookUrl", "sessionId") FROM stdin;
\.


--
-- Data for Name: MessageUpdate; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."MessageUpdate" (id, "keyId", "remoteJid", "fromMe", participant, "pollUpdates", status, "messageId", "instanceId") FROM stdin;
\.


--
-- Data for Name: OpenaiBot; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."OpenaiBot" (id, "assistantId", model, "systemMessages", "assistantMessages", "userMessages", "maxTokens", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "openaiCredsId", "instanceId", enabled, "botType", description, "functionUrl") FROM stdin;
\.


--
-- Data for Name: OpenaiCreds; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."OpenaiCreds" (id, "apiKey", "createdAt", "updatedAt", "instanceId", name) FROM stdin;
\.


--
-- Data for Name: OpenaiSetting; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."OpenaiSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "createdAt", "updatedAt", "openaiCredsId", "openaiIdFallback", "instanceId", "speechToText") FROM stdin;
\.


--
-- Data for Name: Proxy; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Proxy" (id, enabled, host, port, protocol, username, password, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Rabbitmq; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Rabbitmq" (id, enabled, events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Session; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Session" (id, "sessionId", creds, "createdAt") FROM stdin;
cmy4m7hz0000377c650ysfsfy	f70f35b5-e5d0-4005-95cc-eb6e07524c96	"{\\"noiseKey\\":{\\"private\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"UPY4/xSJWojVhXO5FLEux9o0YVDJntp2NTJGwjoLzlU=\\"},\\"public\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"QMHX7FOVPgl+t7608S6ZcEZ97d/qNA0gXLb2/WQZHmc=\\"}},\\"pairingEphemeralKeyPair\\":{\\"private\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"CPvKxt+ko+p0Tb3HsVZ8P/5V5WlyA8xUDKZDLIer3VA=\\"},\\"public\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"QgJ2I31BaEgMbdVVtbswZ+IQ6GNYwrb3iIzkYpxjOWE=\\"}},\\"signedIdentityKey\\":{\\"private\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"eEb78h5mXp0N8j8BdEgMxjnUBoWG8IKNFnYUfDt0V0A=\\"},\\"public\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"dxubF7JIi3r/SxqSWXZgkgAbZtSCFvLHq/bkAty5cQQ=\\"}},\\"signedPreKey\\":{\\"keyPair\\":{\\"private\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"aF0SNJh9AYccr31Rv/QAaHed0qR6WNdtIdi1q1SJ6E8=\\"},\\"public\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"AM0ingEAGLaPORTZOeIu3Hn1WZ09Awb78vCPFOD69T0=\\"}},\\"signature\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"dFiJu6Rd/hcavu3HVA74BP4mVZVas58D+X8LkOZT61GlpyxfjZxnwj3QRQWJfpWRoOVsLJDj7rA74sfsjW1Oig==\\"},\\"keyId\\":1},\\"registrationId\\":232,\\"advSecretKey\\":\\"lodFqh9dF6xISUpFvHd1N4PzF6WahClju9TM2Ql/GDk=\\",\\"processedHistoryMessages\\":[],\\"nextPreKeyId\\":1,\\"firstUnuploadedPreKeyId\\":1,\\"accountSyncCounter\\":0,\\"accountSettings\\":{\\"unarchiveChats\\":false},\\"deviceId\\":\\"56rHF6QhQUyfXqYBaJTvtg\\",\\"phoneId\\":\\"4d5baa63-90ac-48f9-bc68-a708c5b1825c\\",\\"identityId\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"4O4pxMrmRa1INOfxlgykzVzxMuY=\\"},\\"registered\\":false,\\"backupToken\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"Y773v6U1n+bvRLTErvrMfUpBJJA=\\"},\\"registration\\":{}}"	2026-12-26 16:09:35.677
\.


--
-- Data for Name: Setting; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Setting" (id, "rejectCall", "msgCall", "groupsIgnore", "alwaysOnline", "readMessages", "readStatus", "syncFullHistory", "createdAt", "updatedAt", "instanceId") FROM stdin;
cmy4m7hwv000177c6xgysr0ll	f		f	f	f	f	f	2026-12-26 16:09:35.599	2026-12-26 16:09:35.599	f70f35b5-e5d0-4005-95cc-eb6e07524c96
\.


--
-- Data for Name: Sqs; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Sqs" (id, enabled, events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Template; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Template" (id, "templateId", name, template, "createdAt", "updatedAt", "instanceId", "webhookUrl") FROM stdin;
\.


--
-- Data for Name: Typebot; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Typebot" (id, enabled, url, typebot, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "createdAt", "updatedAt", "triggerType", "triggerOperator", "triggerValue", "instanceId", "debounceTime", "ignoreJids", description) FROM stdin;
\.


--
-- Data for Name: TypebotSetting; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."TypebotSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "createdAt", "updatedAt", "instanceId", "debounceTime", "typebotIdFallback", "ignoreJids") FROM stdin;
\.


--
-- Data for Name: Webhook; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Webhook" (id, url, enabled, events, "webhookByEvents", "webhookBase64", "createdAt", "updatedAt", "instanceId", headers) FROM stdin;
\.


--
-- Data for Name: Websocket; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public."Websocket" (id, enabled, events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: evolution
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
efa8c802-422e-4d72-a817-b00cc5657d7d	1af30cbbccd90152fbb1b99a458978e42428a792b822b4b5f9c9c7fffbf7264f	2026-12-26 16:04:50.897265+00	20240819154941_add_context_to_integration_session	\N	\N	2026-12-26 16:04:50.895086+00	1
e7b1152e-4780-44ca-8dbe-512cdb13cd62	7507eff6b49fad53cdd0b3ace500f529597dfa1a8987afbb9807968a8ee8ef49	2026-12-26 16:04:50.721233+00	20240609181238_init	\N	\N	2026-12-26 16:04:50.653885+00	1
da2da848-ccc0-45fe-b3e4-c7312b40662a	8c2a595975dc2f6dee831983304996e25c37014c48291576e7c8044078bfde32	2026-12-26 16:04:50.800928+00	20240722173259_add_name_column_to_openai_creds	\N	\N	2026-12-26 16:04:50.797427+00	1
2a6d2663-dc5f-472b-a23c-ffdfab61282f	914eeefb9eba0dacdbcb7cdbe47567abd957543d6f27c39db4eec6a40c864008	2026-12-26 16:04:50.725458+00	20240610144159_create_column_profile_name_instance	\N	\N	2026-12-26 16:04:50.722117+00	1
764cf78e-ce7b-4a02-ba22-505e256871c0	50d6920345af06dbd5086959784b7e2b4d163a5b555ff1029e5f81678a454444	2026-12-26 16:04:50.729263+00	20240611125754_create_columns_whitelabel_chatwoot	\N	\N	2026-12-26 16:04:50.726306+00	1
b41acd58-fc49-4bcd-8b6b-bd022f915a58	c29ccc88930138c50091712466f3f97bff48f6a0f486dcec5b19dc08c3612973	2026-12-26 16:04:50.840867+00	20240729180347_modify_typebot_session_status_openai_typebot_table	\N	\N	2026-12-26 16:04:50.83171+00	1
5e943608-af86-428d-a815-47dba433820a	b90c49299ed812fb46b71a4f0b9f818b7fc7109c52b1aff227a107236839d93c	2026-12-26 16:04:50.733801+00	20240611202817_create_columns_debounce_time_typebot	\N	\N	2026-12-26 16:04:50.730101+00	1
320c35e2-dcfe-47db-b114-d6f136a0c05a	20b3c04d93799c25fa8b2d0a85d10f9280e915a5d7519542492ed85ff082a3c0	2026-12-26 16:04:50.803931+00	20240722173518_add_name_column_to_openai_creds	\N	\N	2026-12-26 16:04:50.80154+00	1
26824a08-7523-47a1-9b58-87430a2c9331	01303057a037f5dc28272ac513b60d5a75be71d1bf727e671ca538db3268fa2e	2026-12-26 16:04:50.737085+00	20240712144948_add_business_id_column_to_instances	\N	\N	2026-12-26 16:04:50.734644+00	1
ecf31838-bdd1-44f5-9281-e19e6d16e0f6	34235c250eb1f088c285489ad690b4c045680f1638076436cdc66de0ea382cc2	2026-12-26 16:04:50.748137+00	20240712150256_create_templates_table	\N	\N	2026-12-26 16:04:50.738028+00	1
1be4351e-0d0f-4ecf-8e59-327d24fdf98a	0ba192ba428c9ab5a9b31d1f7d73603ee47b6192e2f8c590f6d93ade0dbdbccf	2026-12-26 16:04:50.752237+00	20240712155950_adjusts_in_templates_table	\N	\N	2026-12-26 16:04:50.749016+00	1
27e61a19-5d8d-48ee-bf2a-535d3d635ee6	7ffb91b84cb7aa17b1f488d580626144cd557ccdfaec6654515545401d1938af	2026-12-26 16:04:50.808244+00	20240723152648_adjusts_in_column_openai_creds	\N	\N	2026-12-26 16:04:50.804598+00	1
b47820d2-0d38-40b4-a5fa-2b16fbeb041f	426256b73f7ea52538dc91a890179c841325a9c387cf02885b81971d582af830	2026-12-26 16:04:50.756647+00	20240712162206_remove_templates_table	\N	\N	2026-12-26 16:04:50.752913+00	1
08808d85-49b1-4661-81a2-13b41f402197	3496739609829e80daf733baecd3d3e4e279bf318a99adc1ca3aa1c76f893b2f	2026-12-26 16:04:50.76088+00	20240712223655_column_fallback_typebot	\N	\N	2026-12-26 16:04:50.75751+00	1
3d65af50-7816-4d8b-9400-0ca14b4dda90	c8627bad5d72ee4ef774ed32c95a2524517b0c60c49fa67cd4ba9dff7cbdde3b	2026-12-26 16:04:50.867785+00	20240811021156_add_chat_name_column	\N	\N	2026-12-26 16:04:50.865289+00	1
25293f76-ba02-47a6-b493-491c953b5cd3	bea48f697c0c5db52ade4a3f26c1321e3f5611c80ea50384baa54e58c6b3a79e	2026-12-26 16:04:50.764845+00	20240712230631_column_ignore_jids_typebot	\N	\N	2026-12-26 16:04:50.761719+00	1
b7e03ed8-936b-4bb0-ab6e-f89b4c0186fd	3056f8f1335e8933e4098f005e33cd4821190be2eb76520c0d01e2e13cf6e073	2026-12-26 16:04:50.811269+00	20240723200254_add_webhookurl_on_message	\N	\N	2026-12-26 16:04:50.809009+00	1
f62e7288-f281-4525-9438-7317ae37de8e	1bac56740af5d2d6512b29e7a6e0721d69b2a290400f6660b92b6f2d8b30cd6e	2026-12-26 16:04:50.773683+00	20240713184337_add_media_table	\N	\N	2026-12-26 16:04:50.765621+00	1
375fcb9a-00ec-41d8-8e10-15d165733268	bdd992b253321ca9a9556e30fea5e7760556cb8e80140aec34066301b55dc675	2026-12-26 16:04:50.793516+00	20240718121437_add_openai_tables	\N	\N	2026-12-26 16:04:50.774516+00	1
cc7873bf-005e-49d3-a8fd-888d66e2d6fb	961a8627684fe1e4c7123565db3d16db30768df41881342032f9a2df16145eaf	2026-12-26 16:04:50.855077+00	20240730152156_create_dify_tables	\N	\N	2026-12-26 16:04:50.84171+00	1
ead91acb-ffda-4308-9285-62909ac7f834	8147ec0cc86ac30ea1be05d461559ba5064273a3fcb3227af71ddcd895f5aebe	2026-12-26 16:04:50.796592+00	20240718123923_adjusts_openai_tables	\N	\N	2026-12-26 16:04:50.794187+00	1
5782ace7-385f-4533-a493-c6807f8e5f8e	9d6c9b4ffe51483a851f6507f7aefd2fb34f54a7c28961856e3230fda4f87022	2026-12-26 16:04:50.820525+00	20240725184147_create_template_table	\N	\N	2026-12-26 16:04:50.811968+00	1
372a9d75-e1f8-4fd7-9f99-2a4696907bc0	94e2edb21107895c77b24402f41cd020c7f74dbb39b9a95664a45e62e2582be9	2026-12-26 16:04:50.824653+00	20240725202651_add_webhook_url_template_table	\N	\N	2026-12-26 16:04:50.821454+00	1
55f581c9-f334-4748-a4ce-7438dfd89b97	d0da588e4204c50bde2e41a615b9301afca072991033545b6f4e3e34e088db87	2026-12-26 16:04:50.82829+00	20240725221646_modify_token_instance_table	\N	\N	2026-12-26 16:04:50.825384+00	1
978c978a-dcba-438e-8254-f564283cf0d8	b56b053451d564ff6282078fad4fc7bff4aa71e3b0b8d00bf219da4ed1bc4c86	2026-12-26 16:04:50.858188+00	20240801193907_add_column_speech_to_text_openai_setting_table	\N	\N	2026-12-26 16:04:50.8557+00	1
37c9073f-5de9-4ba1-a1a8-0ee38ec24d85	a80f5c27cd80d088ea69153f8d6f4879406770ffa5a7fd50b28da82bd020322e	2026-12-26 16:04:50.830962+00	20240729115127_modify_trigger_type_openai_typebot_table	\N	\N	2026-12-26 16:04:50.828942+00	1
807671d5-f233-4589-8637-4090fdc7cbb9	428a9148f2a29f773e0c9813149e6d07bf51765e018652aeac0be2141a722b67	2026-12-26 16:04:50.879937+00	20240814173033_add_ignore_jids_chatwoot	\N	\N	2026-12-26 16:04:50.877608+00	1
5dd66f7d-c001-447e-8585-1aad16779721	2b963cbc826ea024f9a643af2d5d9fcea06717c90ec9bacb255d3836efa06aea	2026-12-26 16:04:50.861371+00	20240803163908_add_column_description_on_integrations_table	\N	\N	2026-12-26 16:04:50.858913+00	1
a7635713-a031-420f-8d6a-d255df1cda43	ee44f0420384d55de6d252fffb8f2cfa88479e5811e14cfe975d8edfcc6957e0	2026-12-26 16:04:50.872537+00	20240811183328_add_unique_index_for_remoted_jid_and_instance_in_contacts	\N	\N	2026-12-26 16:04:50.868497+00	1
f9cad85c-6ed0-4f42-a691-1902a4ca8e0c	4d2dd947ebb7515c7c278472a10ebab6d5f41a5ef60e15df717a05d457d5d2aa	2026-12-26 16:04:50.864522+00	20240808210239_add_column_function_url_openaibot_table	\N	\N	2026-12-26 16:04:50.862087+00	1
9b1fdb8a-8da7-4363-a2de-16a645ca2249	29c330029a48aaee63567e63c4f4e57b7c1f5344162b11fbf61a4dc194547861	2026-12-26 16:04:50.876825+00	20240813003116_make_label_unique_for_instance	\N	\N	2026-12-26 16:04:50.873142+00	1
369c3e32-bf0f-406b-b33d-7208ef7f174f	bc5cd1c7fb4df72e88cb4856c9c49ea340284c9d8f389fe558008a921494ed82	2026-12-26 16:04:50.894428+00	20240817110155_add_trigger_type_advanced	\N	\N	2026-12-26 16:04:50.892165+00	1
9e6f08f8-30dc-4457-ad8a-2d8c7cbdff31	e1eb8997ac99fd555b8a9241c817b97fa5614124922b4e6b3cb1751e9e2199c7	2026-12-26 16:04:50.891367+00	20240814202359_integrations_unification	\N	\N	2026-12-26 16:04:50.880711+00	1
6c705570-bdd4-43e8-8881-2299094a83c9	a363a9ebc5bb526e504c4e6f71ed7702a5b6d317db6a9981f36c4560f9147fba	2026-12-26 16:04:50.900886+00	20240821120816_bot_id_integration_session	\N	\N	2026-12-26 16:04:50.897861+00	1
a10cb522-e482-4d8c-b23b-3ee797a2b954	e31947e6c709ee3a62504980ae9ab1ffbfd9faf0cf9ac389cfd6435734c49902	2026-12-26 16:04:50.911544+00	20240821171327_add_generic_bot_table	\N	\N	2026-12-26 16:04:50.901592+00	1
3f64cbcf-df9f-43fe-8c59-5b188df36e1d	18dde8e48c49a97f33f5b789ccd919326253c26d43af72c77f6b13d4285ffba8	2026-12-26 16:04:50.921511+00	20240821194524_add_flowise_table	\N	\N	2026-12-26 16:04:50.912208+00	1
778aefe4-b7eb-4d03-8ffe-cf768e30d1ad	0148a09e0e5eedafe5c5169c6351201a5c70ebaa853456693d75a7b82a851dbe	2026-12-26 16:04:50.92434+00	20240824161333_add_type_on_integration_sessions	\N	\N	2026-12-26 16:04:50.922093+00	1
0be0dc92-2dbf-4e68-99ff-f622b6ab89c9	710e7ee3aabf07aa6ee9bf2865c09f75d461efa5724dd83f5a6f324ea1e5e47c	2026-12-26 16:04:50.93854+00	20240825130616_change_to_evolution_bot	\N	\N	2026-12-26 16:04:50.924939+00	1
033633bb-b185-4bbd-89d9-75ed483de766	d03a8a31df36eb0a07e80cd2a149b6d826e69bb2cb21fbe69943ae5ffba672ad	2026-12-26 16:04:50.944462+00	20240828140837_add_is_on_whatsapp_table	\N	\N	2026-12-26 16:04:50.939262+00	1
3458c06a-0ac2-49cf-b4a1-ca66f93fea55	e927e00343b622bee7dab1b9b5c9fdd95007bfaf9d705ec52db9ecb05fb3d078	2026-12-26 16:04:50.947163+00	20240828141556_remove_name_column_from_on_whatsapp_table	\N	\N	2026-12-26 16:04:50.945052+00	1
6b3ff897-ebf1-460a-ac45-ce63f4f1721a	cf00d8ef2c28cf94aea51e7e2a80ddd65474a4f6c1113abc65dea6cc194c1a57	2026-12-26 16:04:50.954083+00	20240830193533_changed_table_case	\N	\N	2026-12-26 16:04:50.94776+00	1
b42709f0-8268-412f-9851-cae2c6f63da8	1cc60b9c38db62b694f753e2ee4c155e95c66815b5800f6ddb6f7cddec23b1ad	2026-12-26 16:04:50.957076+00	20240906202019_add_headers_on_webhook_config	\N	\N	2026-12-26 16:04:50.954629+00	1
\.


--
-- Name: Chat Chat_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Chat"
    ADD CONSTRAINT "Chat_pkey" PRIMARY KEY (id);


--
-- Name: Chatwoot Chatwoot_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Chatwoot"
    ADD CONSTRAINT "Chatwoot_pkey" PRIMARY KEY (id);


--
-- Name: Contact Contact_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Contact"
    ADD CONSTRAINT "Contact_pkey" PRIMARY KEY (id);


--
-- Name: DifySetting DifySetting_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."DifySetting"
    ADD CONSTRAINT "DifySetting_pkey" PRIMARY KEY (id);


--
-- Name: Dify Dify_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Dify"
    ADD CONSTRAINT "Dify_pkey" PRIMARY KEY (id);


--
-- Name: EvolutionBotSetting EvolutionBotSetting_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."EvolutionBotSetting"
    ADD CONSTRAINT "EvolutionBotSetting_pkey" PRIMARY KEY (id);


--
-- Name: EvolutionBot EvolutionBot_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."EvolutionBot"
    ADD CONSTRAINT "EvolutionBot_pkey" PRIMARY KEY (id);


--
-- Name: FlowiseSetting FlowiseSetting_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."FlowiseSetting"
    ADD CONSTRAINT "FlowiseSetting_pkey" PRIMARY KEY (id);


--
-- Name: Flowise Flowise_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Flowise"
    ADD CONSTRAINT "Flowise_pkey" PRIMARY KEY (id);


--
-- Name: Instance Instance_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Instance"
    ADD CONSTRAINT "Instance_pkey" PRIMARY KEY (id);


--
-- Name: IntegrationSession IntegrationSession_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."IntegrationSession"
    ADD CONSTRAINT "IntegrationSession_pkey" PRIMARY KEY (id);


--
-- Name: IsOnWhatsapp IsOnWhatsapp_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."IsOnWhatsapp"
    ADD CONSTRAINT "IsOnWhatsapp_pkey" PRIMARY KEY (id);


--
-- Name: Label Label_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Label"
    ADD CONSTRAINT "Label_pkey" PRIMARY KEY (id);


--
-- Name: Media Media_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Media"
    ADD CONSTRAINT "Media_pkey" PRIMARY KEY (id);


--
-- Name: MessageUpdate MessageUpdate_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."MessageUpdate"
    ADD CONSTRAINT "MessageUpdate_pkey" PRIMARY KEY (id);


--
-- Name: Message Message_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Message"
    ADD CONSTRAINT "Message_pkey" PRIMARY KEY (id);


--
-- Name: OpenaiBot OpenaiBot_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiBot"
    ADD CONSTRAINT "OpenaiBot_pkey" PRIMARY KEY (id);


--
-- Name: OpenaiCreds OpenaiCreds_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiCreds"
    ADD CONSTRAINT "OpenaiCreds_pkey" PRIMARY KEY (id);


--
-- Name: OpenaiSetting OpenaiSetting_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiSetting"
    ADD CONSTRAINT "OpenaiSetting_pkey" PRIMARY KEY (id);


--
-- Name: Proxy Proxy_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Proxy"
    ADD CONSTRAINT "Proxy_pkey" PRIMARY KEY (id);


--
-- Name: Rabbitmq Rabbitmq_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Rabbitmq"
    ADD CONSTRAINT "Rabbitmq_pkey" PRIMARY KEY (id);


--
-- Name: Session Session_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Session"
    ADD CONSTRAINT "Session_pkey" PRIMARY KEY (id);


--
-- Name: Setting Setting_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Setting"
    ADD CONSTRAINT "Setting_pkey" PRIMARY KEY (id);


--
-- Name: Sqs Sqs_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Sqs"
    ADD CONSTRAINT "Sqs_pkey" PRIMARY KEY (id);


--
-- Name: Template Template_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Template"
    ADD CONSTRAINT "Template_pkey" PRIMARY KEY (id);


--
-- Name: TypebotSetting TypebotSetting_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."TypebotSetting"
    ADD CONSTRAINT "TypebotSetting_pkey" PRIMARY KEY (id);


--
-- Name: Typebot Typebot_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Typebot"
    ADD CONSTRAINT "Typebot_pkey" PRIMARY KEY (id);


--
-- Name: Webhook Webhook_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Webhook"
    ADD CONSTRAINT "Webhook_pkey" PRIMARY KEY (id);


--
-- Name: Websocket Websocket_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Websocket"
    ADD CONSTRAINT "Websocket_pkey" PRIMARY KEY (id);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: Chatwoot_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Chatwoot_instanceId_key" ON public."Chatwoot" USING btree ("instanceId");


--
-- Name: Contact_remoteJid_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Contact_remoteJid_instanceId_key" ON public."Contact" USING btree ("remoteJid", "instanceId");


--
-- Name: DifySetting_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "DifySetting_instanceId_key" ON public."DifySetting" USING btree ("instanceId");


--
-- Name: EvolutionBotSetting_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "EvolutionBotSetting_instanceId_key" ON public."EvolutionBotSetting" USING btree ("instanceId");


--
-- Name: FlowiseSetting_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "FlowiseSetting_instanceId_key" ON public."FlowiseSetting" USING btree ("instanceId");


--
-- Name: Instance_name_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Instance_name_key" ON public."Instance" USING btree (name);


--
-- Name: IsOnWhatsapp_remoteJid_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "IsOnWhatsapp_remoteJid_key" ON public."IsOnWhatsapp" USING btree ("remoteJid");


--
-- Name: Label_labelId_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Label_labelId_instanceId_key" ON public."Label" USING btree ("labelId", "instanceId");


--
-- Name: Media_fileName_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Media_fileName_key" ON public."Media" USING btree ("fileName");


--
-- Name: Media_messageId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Media_messageId_key" ON public."Media" USING btree ("messageId");


--
-- Name: OpenaiCreds_apiKey_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "OpenaiCreds_apiKey_key" ON public."OpenaiCreds" USING btree ("apiKey");


--
-- Name: OpenaiCreds_name_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "OpenaiCreds_name_key" ON public."OpenaiCreds" USING btree (name);


--
-- Name: OpenaiSetting_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "OpenaiSetting_instanceId_key" ON public."OpenaiSetting" USING btree ("instanceId");


--
-- Name: OpenaiSetting_openaiCredsId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "OpenaiSetting_openaiCredsId_key" ON public."OpenaiSetting" USING btree ("openaiCredsId");


--
-- Name: Proxy_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Proxy_instanceId_key" ON public."Proxy" USING btree ("instanceId");


--
-- Name: Rabbitmq_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Rabbitmq_instanceId_key" ON public."Rabbitmq" USING btree ("instanceId");


--
-- Name: Session_sessionId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Session_sessionId_key" ON public."Session" USING btree ("sessionId");


--
-- Name: Setting_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Setting_instanceId_key" ON public."Setting" USING btree ("instanceId");


--
-- Name: Sqs_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Sqs_instanceId_key" ON public."Sqs" USING btree ("instanceId");


--
-- Name: Template_name_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Template_name_key" ON public."Template" USING btree (name);


--
-- Name: Template_templateId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Template_templateId_key" ON public."Template" USING btree ("templateId");


--
-- Name: TypebotSetting_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "TypebotSetting_instanceId_key" ON public."TypebotSetting" USING btree ("instanceId");


--
-- Name: Webhook_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Webhook_instanceId_key" ON public."Webhook" USING btree ("instanceId");


--
-- Name: Websocket_instanceId_key; Type: INDEX; Schema: public; Owner: evolution
--

CREATE UNIQUE INDEX "Websocket_instanceId_key" ON public."Websocket" USING btree ("instanceId");


--
-- Name: Chat Chat_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Chat"
    ADD CONSTRAINT "Chat_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Chatwoot Chatwoot_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Chatwoot"
    ADD CONSTRAINT "Chatwoot_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Contact Contact_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Contact"
    ADD CONSTRAINT "Contact_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: DifySetting DifySetting_difyIdFallback_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."DifySetting"
    ADD CONSTRAINT "DifySetting_difyIdFallback_fkey" FOREIGN KEY ("difyIdFallback") REFERENCES public."Dify"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: DifySetting DifySetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."DifySetting"
    ADD CONSTRAINT "DifySetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Dify Dify_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Dify"
    ADD CONSTRAINT "Dify_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EvolutionBotSetting EvolutionBotSetting_botIdFallback_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."EvolutionBotSetting"
    ADD CONSTRAINT "EvolutionBotSetting_botIdFallback_fkey" FOREIGN KEY ("botIdFallback") REFERENCES public."EvolutionBot"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: EvolutionBotSetting EvolutionBotSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."EvolutionBotSetting"
    ADD CONSTRAINT "EvolutionBotSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EvolutionBot EvolutionBot_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."EvolutionBot"
    ADD CONSTRAINT "EvolutionBot_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: FlowiseSetting FlowiseSetting_flowiseIdFallback_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."FlowiseSetting"
    ADD CONSTRAINT "FlowiseSetting_flowiseIdFallback_fkey" FOREIGN KEY ("flowiseIdFallback") REFERENCES public."Flowise"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: FlowiseSetting FlowiseSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."FlowiseSetting"
    ADD CONSTRAINT "FlowiseSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Flowise Flowise_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Flowise"
    ADD CONSTRAINT "Flowise_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: IntegrationSession IntegrationSession_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."IntegrationSession"
    ADD CONSTRAINT "IntegrationSession_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Label Label_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Label"
    ADD CONSTRAINT "Label_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Media Media_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Media"
    ADD CONSTRAINT "Media_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Media Media_messageId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Media"
    ADD CONSTRAINT "Media_messageId_fkey" FOREIGN KEY ("messageId") REFERENCES public."Message"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: MessageUpdate MessageUpdate_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."MessageUpdate"
    ADD CONSTRAINT "MessageUpdate_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: MessageUpdate MessageUpdate_messageId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."MessageUpdate"
    ADD CONSTRAINT "MessageUpdate_messageId_fkey" FOREIGN KEY ("messageId") REFERENCES public."Message"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Message Message_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Message"
    ADD CONSTRAINT "Message_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Message Message_sessionId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Message"
    ADD CONSTRAINT "Message_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES public."IntegrationSession"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: OpenaiBot OpenaiBot_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiBot"
    ADD CONSTRAINT "OpenaiBot_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiBot OpenaiBot_openaiCredsId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiBot"
    ADD CONSTRAINT "OpenaiBot_openaiCredsId_fkey" FOREIGN KEY ("openaiCredsId") REFERENCES public."OpenaiCreds"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiCreds OpenaiCreds_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiCreds"
    ADD CONSTRAINT "OpenaiCreds_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiSetting OpenaiSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiSetting"
    ADD CONSTRAINT "OpenaiSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiSetting OpenaiSetting_openaiCredsId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiSetting"
    ADD CONSTRAINT "OpenaiSetting_openaiCredsId_fkey" FOREIGN KEY ("openaiCredsId") REFERENCES public."OpenaiCreds"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: OpenaiSetting OpenaiSetting_openaiIdFallback_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."OpenaiSetting"
    ADD CONSTRAINT "OpenaiSetting_openaiIdFallback_fkey" FOREIGN KEY ("openaiIdFallback") REFERENCES public."OpenaiBot"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Proxy Proxy_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Proxy"
    ADD CONSTRAINT "Proxy_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Rabbitmq Rabbitmq_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Rabbitmq"
    ADD CONSTRAINT "Rabbitmq_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Session Session_sessionId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Session"
    ADD CONSTRAINT "Session_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Setting Setting_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Setting"
    ADD CONSTRAINT "Setting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Sqs Sqs_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Sqs"
    ADD CONSTRAINT "Sqs_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Template Template_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Template"
    ADD CONSTRAINT "Template_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: TypebotSetting TypebotSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."TypebotSetting"
    ADD CONSTRAINT "TypebotSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: TypebotSetting TypebotSetting_typebotIdFallback_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."TypebotSetting"
    ADD CONSTRAINT "TypebotSetting_typebotIdFallback_fkey" FOREIGN KEY ("typebotIdFallback") REFERENCES public."Typebot"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Typebot Typebot_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Typebot"
    ADD CONSTRAINT "Typebot_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Webhook Webhook_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Webhook"
    ADD CONSTRAINT "Webhook_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Websocket Websocket_instanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: evolution
--

ALTER TABLE ONLY public."Websocket"
    ADD CONSTRAINT "Websocket_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES public."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict Kps8aUVixxDfjtgTAHlkJF7IhZYkSeggxBhKfFTdvSE5OR2GZKYgr18osqgPlfK

