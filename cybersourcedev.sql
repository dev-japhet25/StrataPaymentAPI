--
-- PostgreSQL database dump
--

-- Dumped from database version 16.4
-- Dumped by pg_dump version 16.4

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
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: active_storage_attachments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.active_storage_attachments (
    id bigint NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    created_at timestamp without time zone NOT NULL
);


ALTER TABLE public.active_storage_attachments OWNER TO postgres;

--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.active_storage_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.active_storage_attachments_id_seq OWNER TO postgres;

--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.active_storage_attachments_id_seq OWNED BY public.active_storage_attachments.id;


--
-- Name: active_storage_blobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.active_storage_blobs (
    id bigint NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying NOT NULL,
    created_at timestamp without time zone NOT NULL
);


ALTER TABLE public.active_storage_blobs OWNER TO postgres;

--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.active_storage_blobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.active_storage_blobs_id_seq OWNER TO postgres;

--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.active_storage_blobs_id_seq OWNED BY public.active_storage_blobs.id;


--
-- Name: active_storage_variant_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.active_storage_variant_records (
    id bigint NOT NULL,
    blob_id bigint NOT NULL,
    variation_digest character varying NOT NULL
);


ALTER TABLE public.active_storage_variant_records OWNER TO postgres;

--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.active_storage_variant_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.active_storage_variant_records_id_seq OWNER TO postgres;

--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.active_storage_variant_records_id_seq OWNED BY public.active_storage_variant_records.id;


--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.ar_internal_metadata OWNER TO postgres;

--
-- Name: payment_bounced_emails; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_bounced_emails (
    id bigint NOT NULL,
    email character varying,
    bounce_type character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.payment_bounced_emails OWNER TO postgres;

--
-- Name: payment_bounced_emails_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_bounced_emails_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_bounced_emails_id_seq OWNER TO postgres;

--
-- Name: payment_bounced_emails_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_bounced_emails_id_seq OWNED BY public.payment_bounced_emails.id;


--
-- Name: payment_deposits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_deposits (
    id bigint NOT NULL,
    payment_merchant_id bigint,
    amount numeric,
    previous_balance numeric DEFAULT 0.0,
    balance numeric DEFAULT 0.0,
    transaction_date timestamp without time zone,
    currency character varying,
    status character varying,
    remarks text,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    initial_amount numeric DEFAULT 0.0
);


ALTER TABLE public.payment_deposits OWNER TO postgres;

--
-- Name: payment_deposits_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_deposits_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_deposits_id_seq OWNER TO postgres;

--
-- Name: payment_deposits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_deposits_id_seq OWNED BY public.payment_deposits.id;


--
-- Name: payment_form_themes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_form_themes (
    id bigint NOT NULL,
    button_text_color character varying,
    button_background_color character varying,
    button_border_color character varying,
    button_border_width character varying,
    button_hover_border_width character varying,
    button_height character varying,
    button_width character varying,
    button_hover_text_color character varying,
    button_hover_background_color character varying,
    button_hover_border_color character varying,
    input_background_color character varying,
    input_text_color character varying,
    input_border_color character varying,
    input_outline_color character varying,
    input_outline_width character varying,
    input_hover_text_color character varying,
    input_hover_border_width character varying,
    input_hover_border_color character varying,
    payment_merchant_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.payment_form_themes OWNER TO postgres;

--
-- Name: payment_form_themes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_form_themes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_form_themes_id_seq OWNER TO postgres;

--
-- Name: payment_form_themes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_form_themes_id_seq OWNED BY public.payment_form_themes.id;


--
-- Name: payment_gateways; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_gateways (
    id bigint NOT NULL,
    name character varying,
    secret_key character varying,
    account_key character varying,
    client_key character varying,
    gateway_type character varying,
    default_charge numeric,
    profit_charge numeric,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    default_for_all boolean DEFAULT false,
    code character varying,
    default_for_withdrawal boolean DEFAULT false
);


ALTER TABLE public.payment_gateways OWNER TO postgres;

--
-- Name: payment_gateways_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_gateways_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_gateways_id_seq OWNER TO postgres;

--
-- Name: payment_gateways_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_gateways_id_seq OWNED BY public.payment_gateways.id;


--
-- Name: payment_gateways_merchants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_gateways_merchants (
    merchant_id bigint NOT NULL,
    gateway_id bigint NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.payment_gateways_merchants OWNER TO postgres;

--
-- Name: payment_line_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_line_items (
    id bigint NOT NULL,
    description character varying,
    currency character varying,
    unit_amount double precision,
    quantity integer,
    metadata jsonb DEFAULT '{}'::jsonb NOT NULL,
    request_log_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.payment_line_items OWNER TO postgres;

--
-- Name: payment_line_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_line_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_line_items_id_seq OWNER TO postgres;

--
-- Name: payment_line_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_line_items_id_seq OWNED BY public.payment_line_items.id;


--
-- Name: payment_merchant_configs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_merchant_configs (
    id bigint NOT NULL,
    show_cards boolean DEFAULT true,
    show_mobile_money boolean DEFAULT true,
    default_logo character varying,
    payment_merchant_id bigint,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    send_customer_email boolean DEFAULT true,
    receive_transaction_emails boolean DEFAULT false
);


ALTER TABLE public.payment_merchant_configs OWNER TO postgres;

--
-- Name: payment_merchant_configs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_merchant_configs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_merchant_configs_id_seq OWNER TO postgres;

--
-- Name: payment_merchant_configs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_merchant_configs_id_seq OWNED BY public.payment_merchant_configs.id;


--
-- Name: payment_merchants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_merchants (
    id bigint NOT NULL,
    account_name character varying,
    access_key character varying,
    is_active boolean,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    profile_id character varying,
    user_user_id bigint,
    secret_key character varying,
    token character varying,
    total_balance numeric DEFAULT 0.0,
    total_withdrawals numeric DEFAULT 0.0,
    currency character varying,
    total_income numeric DEFAULT 0.0,
    deleted_at timestamp without time zone,
    hubtel_account character varying,
    hubtel_client character varying,
    hubtel_secret character varying,
    bank_name character varying,
    bank_branch character varying,
    account_number character varying,
    billing_address text,
    mailing_address text,
    physical_address text,
    contact_person character varying,
    contact_phone_number character varying,
    display_name character varying,
    public_id uuid DEFAULT gen_random_uuid(),
    notification_email character varying,
    risk_level character varying DEFAULT 'NORMAL'::character varying
);


ALTER TABLE public.payment_merchants OWNER TO postgres;

--
-- Name: payment_merchants_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_merchants_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_merchants_id_seq OWNER TO postgres;

--
-- Name: payment_merchants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_merchants_id_seq OWNED BY public.payment_merchants.id;


--
-- Name: payment_payment_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_payment_types (
    id bigint NOT NULL,
    code character varying NOT NULL,
    name character varying NOT NULL,
    currencies character varying[] DEFAULT '{}'::character varying[] NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.payment_payment_types OWNER TO postgres;

--
-- Name: payment_payment_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_payment_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_payment_types_id_seq OWNER TO postgres;

--
-- Name: payment_payment_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_payment_types_id_seq OWNED BY public.payment_payment_types.id;


--
-- Name: payment_payout_charges; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_payout_charges (
    id bigint NOT NULL,
    mtn_gh numeric,
    vodafone_gh numeric,
    airtel_gh numeric,
    payment_merchant_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.payment_payout_charges OWNER TO postgres;

--
-- Name: payment_payout_charges_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_payout_charges_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_payout_charges_id_seq OWNER TO postgres;

--
-- Name: payment_payout_charges_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_payout_charges_id_seq OWNED BY public.payment_payout_charges.id;


--
-- Name: payment_payouts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_payouts (
    id bigint NOT NULL,
    payment_merchant_id bigint,
    previous_balance numeric DEFAULT 0.0,
    balance numeric DEFAULT 0.0,
    amount numeric,
    currency character varying,
    remarks text,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    transaction_id character varying,
    transaction_start_date timestamp without time zone,
    transaction_end_date timestamp without time zone,
    object character varying,
    destination character varying,
    failure_message character varying,
    failure_code character varying,
    metadata jsonb,
    statement_descriptor character varying,
    status character varying,
    destination_type character varying,
    transaction_date timestamp without time zone,
    public_id uuid DEFAULT gen_random_uuid(),
    charge numeric,
    reference_number character varying,
    gateway_code character varying,
    callback_url character varying,
    refunded boolean DEFAULT false,
    send_merchant_email boolean DEFAULT false
);


ALTER TABLE public.payment_payouts OWNER TO postgres;

--
-- Name: payment_payouts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_payouts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_payouts_id_seq OWNER TO postgres;

--
-- Name: payment_payouts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_payouts_id_seq OWNED BY public.payment_payouts.id;


--
-- Name: payment_request_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_request_logs (
    id bigint NOT NULL,
    transaction_uuid character varying,
    reference_number character varying,
    amount numeric,
    status character varying,
    internal_ref character varying,
    response text,
    deleted_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    payment_merchant_id bigint,
    payment_token character varying,
    currency character varying,
    tokenize boolean DEFAULT false,
    metadata jsonb,
    redirect_url character varying,
    subscription_frequency character varying,
    subscription_start_date date,
    product_image_url character varying,
    payment_subscription_id bigint,
    billing_address jsonb,
    customer_first_name character varying,
    customer_last_name character varying,
    customer_other_names character varying,
    email character varying,
    phone_number character varying,
    customer_full_name character varying,
    payment_method_code character varying,
    callback_url character varying,
    amount_after_charges numeric,
    settlement_date timestamp without time zone,
    transaction_date timestamp without time zone,
    payment_payout_id bigint,
    product_list jsonb,
    charge_customer boolean DEFAULT false,
    temp_client_ref character varying,
    charges numeric,
    gateway_code character varying,
    customer_comments character varying,
    client_ip character varying,
    device_fingerprint character varying,
    profit numeric DEFAULT 0.0,
    payment_source_type character varying,
    payment_source_number character varying,
    payment_source_expiry character varying,
    payment_source_token character varying,
    payment_source_object_type character varying,
    original_currency character varying,
    original_amount numeric,
    browser_name character varying,
    string character varying,
    browser_version character varying,
    operating_system character varying,
    operating_system_version character varying,
    user_agent_raw character varying,
    device_name character varying,
    device_version character varying,
    fee_amount integer,
    fee_percent numeric,
    fee_destination character varying,
    use_3d_secure boolean DEFAULT false,
    processor_transaction_id character varying
);


ALTER TABLE public.payment_request_logs OWNER TO postgres;

--
-- Name: payment_request_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_request_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_request_logs_id_seq OWNER TO postgres;

--
-- Name: payment_request_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_request_logs_id_seq OWNED BY public.payment_request_logs.id;


--
-- Name: payment_service_charge_configs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_service_charge_configs (
    id bigint NOT NULL,
    payment_merchant_id bigint NOT NULL,
    payment_payment_type_id bigint NOT NULL,
    charge numeric,
    capped_condition character varying DEFAULT ''::character varying NOT NULL,
    capped_amount numeric,
    capped_charge numeric,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.payment_service_charge_configs OWNER TO postgres;

--
-- Name: payment_service_charge_configs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_service_charge_configs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_service_charge_configs_id_seq OWNER TO postgres;

--
-- Name: payment_service_charge_configs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_service_charge_configs_id_seq OWNED BY public.payment_service_charge_configs.id;


--
-- Name: payment_subscriptions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_subscriptions (
    id bigint NOT NULL,
    customer_first_name character varying,
    subscription_token character varying,
    payment_merchant_id bigint,
    amount numeric,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    frequency character varying,
    start_date date,
    currency character varying,
    customer_last_name character varying,
    customer_other_names character varying,
    card_number character varying,
    card_expiry character varying,
    email character varying,
    product_list jsonb,
    callback_url character varying,
    phone_number character varying,
    metadata jsonb,
    status boolean,
    public_id uuid DEFAULT gen_random_uuid(),
    redirect_url character varying,
    product_image_url character varying,
    object character varying,
    deleted_at timestamp without time zone,
    page_name character varying,
    slug character varying,
    allow_customer_comments boolean DEFAULT false
);


ALTER TABLE public.payment_subscriptions OWNER TO postgres;

--
-- Name: payment_subscriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_subscriptions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_subscriptions_id_seq OWNER TO postgres;

--
-- Name: payment_subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_subscriptions_id_seq OWNED BY public.payment_subscriptions.id;


--
-- Name: payment_transactional_emails; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_transactional_emails (
    id bigint NOT NULL,
    email character varying,
    "to" character varying,
    subject character varying,
    template character varying,
    user_user_id bigint,
    template_data text,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    emailable_id character varying,
    emailable_type character varying
);


ALTER TABLE public.payment_transactional_emails OWNER TO postgres;

--
-- Name: payment_transactional_emails_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_transactional_emails_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_transactional_emails_id_seq OWNER TO postgres;

--
-- Name: payment_transactional_emails_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_transactional_emails_id_seq OWNED BY public.payment_transactional_emails.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


ALTER TABLE public.schema_migrations OWNER TO postgres;

--
-- Name: service_charges; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service_charges (
    id bigint NOT NULL,
    mtn_gh numeric,
    card numeric,
    vodafone_gh numeric,
    tigo_gh numeric,
    airtel_gh numeric,
    payment_merchant_id bigint,
    charge_customer boolean DEFAULT true,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.service_charges OWNER TO postgres;

--
-- Name: service_charges_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_charges_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.service_charges_id_seq OWNER TO postgres;

--
-- Name: service_charges_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_charges_id_seq OWNED BY public.service_charges.id;


--
-- Name: user_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_users (
    id bigint NOT NULL,
    email character varying DEFAULT ''::character varying NOT NULL,
    encrypted_password character varying DEFAULT ''::character varying NOT NULL,
    reset_password_token character varying,
    reset_password_sent_at timestamp without time zone,
    remember_created_at timestamp without time zone,
    sign_in_count integer DEFAULT 0 NOT NULL,
    current_sign_in_at timestamp without time zone,
    last_sign_in_at timestamp without time zone,
    deleted_at timestamp without time zone,
    current_sign_in_ip character varying,
    last_sign_in_ip character varying,
    confirmation_token character varying,
    confirmed_at timestamp without time zone,
    confirmation_sent_at timestamp without time zone,
    unconfirmed_email character varying,
    failed_attempts integer DEFAULT 0 NOT NULL,
    unlock_token character varying,
    locked_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    organization_name character varying DEFAULT ''::character varying NOT NULL,
    superadmin_role boolean,
    supervisor_role boolean,
    user_role boolean,
    full_name character varying,
    is_suspended boolean DEFAULT false,
    barclays_admin_role boolean DEFAULT false
);


ALTER TABLE public.user_users OWNER TO postgres;

--
-- Name: user_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_users_id_seq OWNER TO postgres;

--
-- Name: user_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_users_id_seq OWNED BY public.user_users.id;


--
-- Name: ussd_sms_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ussd_sms_tokens (
    id bigint NOT NULL,
    phone_number character varying NOT NULL,
    service_code character varying,
    session_id character varying,
    operator character varying,
    expiry_date timestamp without time zone NOT NULL,
    is_verified boolean DEFAULT false,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.ussd_sms_tokens OWNER TO postgres;

--
-- Name: ussd_sms_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ussd_sms_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ussd_sms_tokens_id_seq OWNER TO postgres;

--
-- Name: ussd_sms_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ussd_sms_tokens_id_seq OWNED BY public.ussd_sms_tokens.id;


--
-- Name: versions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.versions (
    id bigint NOT NULL,
    item_type character varying NOT NULL,
    item_id integer NOT NULL,
    event character varying NOT NULL,
    whodunnit character varying,
    object text,
    ip character varying,
    user_agent character varying,
    accept character varying,
    host character varying,
    referer character varying,
    remote_addr character varying,
    created_at timestamp without time zone,
    object_changes text
);


ALTER TABLE public.versions OWNER TO postgres;

--
-- Name: versions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.versions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.versions_id_seq OWNER TO postgres;

--
-- Name: versions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.versions_id_seq OWNED BY public.versions.id;


--
-- Name: active_storage_attachments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET DEFAULT nextval('public.active_storage_attachments_id_seq'::regclass);


--
-- Name: active_storage_blobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET DEFAULT nextval('public.active_storage_blobs_id_seq'::regclass);


--
-- Name: active_storage_variant_records id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET DEFAULT nextval('public.active_storage_variant_records_id_seq'::regclass);


--
-- Name: payment_bounced_emails id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_bounced_emails ALTER COLUMN id SET DEFAULT nextval('public.payment_bounced_emails_id_seq'::regclass);


--
-- Name: payment_deposits id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_deposits ALTER COLUMN id SET DEFAULT nextval('public.payment_deposits_id_seq'::regclass);


--
-- Name: payment_form_themes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_form_themes ALTER COLUMN id SET DEFAULT nextval('public.payment_form_themes_id_seq'::regclass);


--
-- Name: payment_gateways id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_gateways ALTER COLUMN id SET DEFAULT nextval('public.payment_gateways_id_seq'::regclass);


--
-- Name: payment_line_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_line_items ALTER COLUMN id SET DEFAULT nextval('public.payment_line_items_id_seq'::regclass);


--
-- Name: payment_merchant_configs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_merchant_configs ALTER COLUMN id SET DEFAULT nextval('public.payment_merchant_configs_id_seq'::regclass);


--
-- Name: payment_merchants id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_merchants ALTER COLUMN id SET DEFAULT nextval('public.payment_merchants_id_seq'::regclass);


--
-- Name: payment_payment_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_payment_types ALTER COLUMN id SET DEFAULT nextval('public.payment_payment_types_id_seq'::regclass);


--
-- Name: payment_payout_charges id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_payout_charges ALTER COLUMN id SET DEFAULT nextval('public.payment_payout_charges_id_seq'::regclass);


--
-- Name: payment_payouts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_payouts ALTER COLUMN id SET DEFAULT nextval('public.payment_payouts_id_seq'::regclass);


--
-- Name: payment_request_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_request_logs ALTER COLUMN id SET DEFAULT nextval('public.payment_request_logs_id_seq'::regclass);


--
-- Name: payment_service_charge_configs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_service_charge_configs ALTER COLUMN id SET DEFAULT nextval('public.payment_service_charge_configs_id_seq'::regclass);


--
-- Name: payment_subscriptions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_subscriptions ALTER COLUMN id SET DEFAULT nextval('public.payment_subscriptions_id_seq'::regclass);


--
-- Name: payment_transactional_emails id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_transactional_emails ALTER COLUMN id SET DEFAULT nextval('public.payment_transactional_emails_id_seq'::regclass);


--
-- Name: service_charges id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_charges ALTER COLUMN id SET DEFAULT nextval('public.service_charges_id_seq'::regclass);


--
-- Name: user_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_users ALTER COLUMN id SET DEFAULT nextval('public.user_users_id_seq'::regclass);


--
-- Name: ussd_sms_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ussd_sms_tokens ALTER COLUMN id SET DEFAULT nextval('public.ussd_sms_tokens_id_seq'::regclass);


--
-- Name: versions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.versions ALTER COLUMN id SET DEFAULT nextval('public.versions_id_seq'::regclass);


--
-- Data for Name: active_storage_attachments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.active_storage_attachments (id, name, record_type, record_id, blob_id, created_at) FROM stdin;
\.


--
-- Data for Name: active_storage_blobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.active_storage_blobs (id, key, filename, content_type, metadata, service_name, byte_size, checksum, created_at) FROM stdin;
\.


--
-- Data for Name: active_storage_variant_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.active_storage_variant_records (id, blob_id, variation_digest) FROM stdin;
\.


--
-- Data for Name: ar_internal_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ar_internal_metadata (key, value, created_at, updated_at) FROM stdin;
environment	development	2024-11-27 17:53:14.92001	2024-11-27 17:53:14.92001
\.


--
-- Data for Name: payment_bounced_emails; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_bounced_emails (id, email, bounce_type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: payment_deposits; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_deposits (id, payment_merchant_id, amount, previous_balance, balance, transaction_date, currency, status, remarks, created_at, updated_at, initial_amount) FROM stdin;
\.


--
-- Data for Name: payment_form_themes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_form_themes (id, button_text_color, button_background_color, button_border_color, button_border_width, button_hover_border_width, button_height, button_width, button_hover_text_color, button_hover_background_color, button_hover_border_color, input_background_color, input_text_color, input_border_color, input_outline_color, input_outline_width, input_hover_text_color, input_hover_border_width, input_hover_border_color, payment_merchant_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: payment_gateways; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_gateways (id, name, secret_key, account_key, client_key, gateway_type, default_charge, profit_charge, created_at, updated_at, default_for_all, code, default_for_withdrawal) FROM stdin;
1	GT API	\N	\N	\N	1	\N	\N	2024-11-27 17:53:14.478484	2024-11-27 17:53:14.478484	t	gt_api	f
\.


--
-- Data for Name: payment_gateways_merchants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_gateways_merchants (merchant_id, gateway_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: payment_line_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_line_items (id, description, currency, unit_amount, quantity, metadata, request_log_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: payment_merchant_configs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_merchant_configs (id, show_cards, show_mobile_money, default_logo, payment_merchant_id, created_at, updated_at, send_customer_email, receive_transaction_emails) FROM stdin;
\.


--
-- Data for Name: payment_merchants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_merchants (id, account_name, access_key, is_active, created_at, updated_at, profile_id, user_user_id, secret_key, token, total_balance, total_withdrawals, currency, total_income, deleted_at, hubtel_account, hubtel_client, hubtel_secret, bank_name, bank_branch, account_number, billing_address, mailing_address, physical_address, contact_person, contact_phone_number, display_name, public_id, notification_email, risk_level) FROM stdin;
\.


--
-- Data for Name: payment_payment_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_payment_types (id, code, name, currencies, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: payment_payout_charges; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_payout_charges (id, mtn_gh, vodafone_gh, airtel_gh, payment_merchant_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: payment_payouts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_payouts (id, payment_merchant_id, previous_balance, balance, amount, currency, remarks, created_at, updated_at, transaction_id, transaction_start_date, transaction_end_date, object, destination, failure_message, failure_code, metadata, statement_descriptor, status, destination_type, transaction_date, public_id, charge, reference_number, gateway_code, callback_url, refunded, send_merchant_email) FROM stdin;
\.


--
-- Data for Name: payment_request_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_request_logs (id, transaction_uuid, reference_number, amount, status, internal_ref, response, deleted_at, created_at, updated_at, payment_merchant_id, payment_token, currency, tokenize, metadata, redirect_url, subscription_frequency, subscription_start_date, product_image_url, payment_subscription_id, billing_address, customer_first_name, customer_last_name, customer_other_names, email, phone_number, customer_full_name, payment_method_code, callback_url, amount_after_charges, settlement_date, transaction_date, payment_payout_id, product_list, charge_customer, temp_client_ref, charges, gateway_code, customer_comments, client_ip, device_fingerprint, profit, payment_source_type, payment_source_number, payment_source_expiry, payment_source_token, payment_source_object_type, original_currency, original_amount, browser_name, string, browser_version, operating_system, operating_system_version, user_agent_raw, device_name, device_version, fee_amount, fee_percent, fee_destination, use_3d_secure, processor_transaction_id) FROM stdin;
\.


--
-- Data for Name: payment_service_charge_configs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_service_charge_configs (id, payment_merchant_id, payment_payment_type_id, charge, capped_condition, capped_amount, capped_charge, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: payment_subscriptions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_subscriptions (id, customer_first_name, subscription_token, payment_merchant_id, amount, created_at, updated_at, frequency, start_date, currency, customer_last_name, customer_other_names, card_number, card_expiry, email, product_list, callback_url, phone_number, metadata, status, public_id, redirect_url, product_image_url, object, deleted_at, page_name, slug, allow_customer_comments) FROM stdin;
\.


--
-- Data for Name: payment_transactional_emails; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_transactional_emails (id, email, "to", subject, template, user_user_id, template_data, created_at, updated_at, emailable_id, emailable_type) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.schema_migrations (version) FROM stdin;
20170809131345
20170809144103
20170809144930
20170809155524
20170810154547
20170810155422
20170822152637
20170824154439
20170831140505
20170907122850
20170913141459
20180116154742
20180118155213
20180124154846
20180130141359
20180130150626
20180130152931
20180130165339
20180131105444
20180212100435
20180418111848
20180419101223
20180430152123
20180430163332
20180503132811
20180509163057
20180510155024
20180514104624
20180518133516
20180611114501
20180612103814
20180612163223
20180612163332
20180621141922
20180622095137
20180622141148
20180624112330
20180626142547
20180626142632
20180626152129
20180628151905
20180628154950
20180629111605
20180727155534
20180730125457
20180730153111
20180731150510
20180904120016
20180905094603
20180925114335
20180925134040
20180925134041
20181024143231
20181026170611
20181102092956
20181102131516
20181106145917
20181106162329
20181108094712
20181108095500
20181108095741
20181112163931
20181113112715
20181114145836
20181119110640
20181121144514
20181122165355
20181211094950
20181211143523
20190110142015
20190110142339
20190115163142
20190121095639
20190205160710
20190211113932
20190212093945
20190314131345
20190314134404
20190401135053
20190401151033
20190416151430
20190418145317
20190610155909
20190705140937
20190705141331
20190705141621
20190718103536
20190722110336
20190826113749
20191001151017
20200124142845
20200124144612
20200206111345
20200212102634
20200618170330
20200619142227
20200703135547
20200720105600
20200731123510
20200805145712
20200908105553
20200908112801
20200911171555
20201111131610
20201116125050
20210125132144
20210125180157
20220128021229
20220128031146
20220206192947
20220810014050
20240312160927
20241106075850
\.


--
-- Data for Name: service_charges; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service_charges (id, mtn_gh, card, vodafone_gh, tigo_gh, airtel_gh, payment_merchant_id, charge_customer, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: user_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_users (id, email, encrypted_password, reset_password_token, reset_password_sent_at, remember_created_at, sign_in_count, current_sign_in_at, last_sign_in_at, deleted_at, current_sign_in_ip, last_sign_in_ip, confirmation_token, confirmed_at, confirmation_sent_at, unconfirmed_email, failed_attempts, unlock_token, locked_at, created_at, updated_at, organization_name, superadmin_role, supervisor_role, user_role, full_name, is_suspended, barclays_admin_role) FROM stdin;
2	okwesi73@gmail.com	$2a$11$ebHBuIhKpHxMf.n9XyHmJOTrr4tGpc/F7QOLerfU5G3Zf/ugvF4V.	\N	\N	\N	2	2024-11-27 19:17:56.502605	2024-11-27 19:10:47.898978	\N	::1	::1	Euq2wEx5P_xZyWwDraRJ	2024-11-27 19:07:48.622552	2024-11-27 19:07:48.622552	true	0	\N	\N	2024-11-27 19:07:48.622497	2024-11-27 19:17:56.503058	Kencorp 	t	t	t	owusu kenneth gyamfi	t	t
\.


--
-- Data for Name: ussd_sms_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ussd_sms_tokens (id, phone_number, service_code, session_id, operator, expiry_date, is_verified, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: versions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.versions (id, item_type, item_id, event, whodunnit, object, ip, user_agent, accept, host, referer, remote_addr, created_at, object_changes) FROM stdin;
1	Payment::Gateway	1	create	\N	\N	\N	\N	\N	\N	\N	\N	2024-11-27 17:53:14.478484	---\nid:\n-\n- 1\nname:\n-\n- GT API\ngateway_type:\n-\n- '1'\ncreated_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: &1 2024-11-27 17:53:14.478484000 Z\n  zone: &2 !ruby/object:ActiveSupport::TimeZone\n    name: Etc/UTC\n  time: 2024-11-27 17:53:14.478484000 Z\nupdated_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: *1\n  zone: *2\n  time: 2024-11-27 17:53:14.478484000 Z\ndefault_for_all:\n- false\n- true\ncode:\n-\n- gt_api\n
2	User::User	1	create	\N	\N	\N	\N	\N	\N	\N	\N	2024-11-27 19:02:58.694326	---\nid:\n-\n- 1\nemail:\n- ''\n- okwesi@gmail.com\nencrypted_password:\n- ''\n- "$2a$11$hUDuPlSyerO2zvhYDWQd6.81rRynpKX3qXt3pII59pdVcuJzv42uy"\nconfirmation_token:\n-\n- e4L6_qAsYEG5aHyybBWA\nconfirmation_sent_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:02:58.694427000 Z\n  zone: &1 !ruby/object:ActiveSupport::TimeZone\n    name: Etc/UTC\n  time: 2024-11-27 19:02:58.694427000 Z\ncreated_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: &2 2024-11-27 19:02:58.694326000 Z\n  zone: *1\n  time: 2024-11-27 19:02:58.694326000 Z\nupdated_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: *2\n  zone: *1\n  time: 2024-11-27 19:02:58.694326000 Z\norganization_name:\n- ''\n- 'Kencorp '\nuser_role:\n-\n- true\nfull_name:\n-\n- owusu kenneth gyamfi\nis_suspended:\n- false\n- true\n
3	User::User	2	create	\N	\N	\N	\N	\N	\N	\N	\N	2024-11-27 19:07:48.622497	---\nid:\n-\n- 2\nemail:\n- ''\n- okwesi73@gmail.com\nencrypted_password:\n- ''\n- "$2a$11$ebHBuIhKpHxMf.n9XyHmJOTrr4tGpc/F7QOLerfU5G3Zf/ugvF4V."\nconfirmation_token:\n-\n- Euq2wEx5P_xZyWwDraRJ\nconfirmation_sent_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622552000 Z\n  zone: &1 !ruby/object:ActiveSupport::TimeZone\n    name: Etc/UTC\n  time: 2024-11-27 19:07:48.622552000 Z\ncreated_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: &2 2024-11-27 19:07:48.622497000 Z\n  zone: *1\n  time: 2024-11-27 19:07:48.622497000 Z\nupdated_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: *2\n  zone: *1\n  time: 2024-11-27 19:07:48.622497000 Z\norganization_name:\n- ''\n- 'Kencorp '\nuser_role:\n-\n- true\nfull_name:\n-\n- owusu kenneth gyamfi\nis_suspended:\n- false\n- true\n
4	User::User	2	update	\N	---\nfailed_attempts: 0\nlast_sign_in_at:\ncurrent_sign_in_at:\nlast_sign_in_ip:\ncurrent_sign_in_ip:\nsign_in_count: 0\nid: 2\nemail: okwesi73@gmail.com\nencrypted_password: "$2a$11$ebHBuIhKpHxMf.n9XyHmJOTrr4tGpc/F7QOLerfU5G3Zf/ugvF4V."\nreset_password_token:\nreset_password_sent_at:\nremember_created_at:\ndeleted_at:\nconfirmation_token: Euq2wEx5P_xZyWwDraRJ\nconfirmed_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622552000 Z\n  zone: &1 !ruby/object:ActiveSupport::TimeZone\n    name: Etc/UTC\n  time: 2024-11-27 19:07:48.622552000 Z\nconfirmation_sent_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622552000 Z\n  zone: *1\n  time: 2024-11-27 19:07:48.622552000 Z\nunconfirmed_email: 'true'\nunlock_token:\nlocked_at:\ncreated_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622497000 Z\n  zone: *1\n  time: 2024-11-27 19:07:48.622497000 Z\nupdated_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622497000 Z\n  zone: *1\n  time: 2024-11-27 19:07:48.622497000 Z\norganization_name: 'Kencorp '\nsuperadmin_role: true\nsupervisor_role: true\nuser_role: true\nfull_name: owusu kenneth gyamfi\nis_suspended: true\nbarclays_admin_role: true\n	\N	\N	\N	\N	\N	\N	2024-11-27 19:10:47.899454	---\nsign_in_count:\n- 0\n- 1\ncurrent_sign_in_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: &1 2024-11-27 19:10:47.898978000 Z\n  zone: &2 !ruby/object:ActiveSupport::TimeZone\n    name: Etc/UTC\n  time: 2024-11-27 19:10:47.898978000 Z\nlast_sign_in_at:\n-\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: *1\n  zone: *2\n  time: 2024-11-27 19:10:47.898978000 Z\ncurrent_sign_in_ip:\n-\n- "::1"\nlast_sign_in_ip:\n-\n- "::1"\nupdated_at:\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622497000 Z\n  zone: *2\n  time: 2024-11-27 19:07:48.622497000 Z\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:10:47.899454000 Z\n  zone: *2\n  time: 2024-11-27 19:10:47.899454000 Z\n
5	User::User	2	update	\N	---\nfailed_attempts: 0\nlast_sign_in_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:10:47.898978000 Z\n  zone: &1 !ruby/object:ActiveSupport::TimeZone\n    name: Etc/UTC\n  time: 2024-11-27 19:10:47.898978000 Z\ncurrent_sign_in_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:10:47.898978000 Z\n  zone: *1\n  time: 2024-11-27 19:10:47.898978000 Z\nlast_sign_in_ip: "::1"\ncurrent_sign_in_ip: "::1"\nsign_in_count: 1\nid: 2\nemail: okwesi73@gmail.com\nencrypted_password: "$2a$11$ebHBuIhKpHxMf.n9XyHmJOTrr4tGpc/F7QOLerfU5G3Zf/ugvF4V."\nreset_password_token:\nreset_password_sent_at:\nremember_created_at:\ndeleted_at:\nconfirmation_token: Euq2wEx5P_xZyWwDraRJ\nconfirmed_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622552000 Z\n  zone: *1\n  time: 2024-11-27 19:07:48.622552000 Z\nconfirmation_sent_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622552000 Z\n  zone: *1\n  time: 2024-11-27 19:07:48.622552000 Z\nunconfirmed_email: 'true'\nunlock_token:\nlocked_at:\ncreated_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:07:48.622497000 Z\n  zone: *1\n  time: 2024-11-27 19:07:48.622497000 Z\nupdated_at: !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:10:47.899454000 Z\n  zone: *1\n  time: 2024-11-27 19:10:47.899454000 Z\norganization_name: 'Kencorp '\nsuperadmin_role: true\nsupervisor_role: true\nuser_role: true\nfull_name: owusu kenneth gyamfi\nis_suspended: true\nbarclays_admin_role: true\n	\N	\N	\N	\N	\N	\N	2024-11-27 19:17:56.503058	---\nsign_in_count:\n- 1\n- 2\ncurrent_sign_in_at:\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:10:47.898978000 Z\n  zone: &1 !ruby/object:ActiveSupport::TimeZone\n    name: Etc/UTC\n  time: 2024-11-27 19:10:47.898978000 Z\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:17:56.502605000 Z\n  zone: *1\n  time: 2024-11-27 19:17:56.502605000 Z\nupdated_at:\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:10:47.899454000 Z\n  zone: *1\n  time: 2024-11-27 19:10:47.899454000 Z\n- !ruby/object:ActiveSupport::TimeWithZone\n  utc: 2024-11-27 19:17:56.503058000 Z\n  zone: *1\n  time: 2024-11-27 19:17:56.503058000 Z\n
\.


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.active_storage_attachments_id_seq', 1, false);


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.active_storage_blobs_id_seq', 1, false);


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.active_storage_variant_records_id_seq', 1, false);


--
-- Name: payment_bounced_emails_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_bounced_emails_id_seq', 1, false);


--
-- Name: payment_deposits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_deposits_id_seq', 1, false);


--
-- Name: payment_form_themes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_form_themes_id_seq', 1, false);


--
-- Name: payment_gateways_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_gateways_id_seq', 1, true);


--
-- Name: payment_line_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_line_items_id_seq', 1, false);


--
-- Name: payment_merchant_configs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_merchant_configs_id_seq', 1, false);


--
-- Name: payment_merchants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_merchants_id_seq', 1, false);


--
-- Name: payment_payment_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_payment_types_id_seq', 1, false);


--
-- Name: payment_payout_charges_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_payout_charges_id_seq', 1, false);


--
-- Name: payment_payouts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_payouts_id_seq', 1, false);


--
-- Name: payment_request_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_request_logs_id_seq', 1, false);


--
-- Name: payment_service_charge_configs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_service_charge_configs_id_seq', 1, false);


--
-- Name: payment_subscriptions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_subscriptions_id_seq', 1, false);


--
-- Name: payment_transactional_emails_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_transactional_emails_id_seq', 1, false);


--
-- Name: service_charges_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_charges_id_seq', 1, false);


--
-- Name: user_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_users_id_seq', 2, true);


--
-- Name: ussd_sms_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ussd_sms_tokens_id_seq', 1, false);


--
-- Name: versions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.versions_id_seq', 5, true);


--
-- Name: active_storage_attachments active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_blobs active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_blobs
    ADD CONSTRAINT active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: active_storage_variant_records active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: payment_bounced_emails payment_bounced_emails_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_bounced_emails
    ADD CONSTRAINT payment_bounced_emails_pkey PRIMARY KEY (id);


--
-- Name: payment_deposits payment_deposits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_deposits
    ADD CONSTRAINT payment_deposits_pkey PRIMARY KEY (id);


--
-- Name: payment_form_themes payment_form_themes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_form_themes
    ADD CONSTRAINT payment_form_themes_pkey PRIMARY KEY (id);


--
-- Name: payment_gateways payment_gateways_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_gateways
    ADD CONSTRAINT payment_gateways_pkey PRIMARY KEY (id);


--
-- Name: payment_line_items payment_line_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_line_items
    ADD CONSTRAINT payment_line_items_pkey PRIMARY KEY (id);


--
-- Name: payment_merchant_configs payment_merchant_configs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_merchant_configs
    ADD CONSTRAINT payment_merchant_configs_pkey PRIMARY KEY (id);


--
-- Name: payment_merchants payment_merchants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_merchants
    ADD CONSTRAINT payment_merchants_pkey PRIMARY KEY (id);


--
-- Name: payment_payment_types payment_payment_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_payment_types
    ADD CONSTRAINT payment_payment_types_pkey PRIMARY KEY (id);


--
-- Name: payment_payout_charges payment_payout_charges_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_payout_charges
    ADD CONSTRAINT payment_payout_charges_pkey PRIMARY KEY (id);


--
-- Name: payment_payouts payment_payouts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_payouts
    ADD CONSTRAINT payment_payouts_pkey PRIMARY KEY (id);


--
-- Name: payment_request_logs payment_request_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_request_logs
    ADD CONSTRAINT payment_request_logs_pkey PRIMARY KEY (id);


--
-- Name: payment_service_charge_configs payment_service_charge_configs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_service_charge_configs
    ADD CONSTRAINT payment_service_charge_configs_pkey PRIMARY KEY (id);


--
-- Name: payment_subscriptions payment_subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_subscriptions
    ADD CONSTRAINT payment_subscriptions_pkey PRIMARY KEY (id);


--
-- Name: payment_transactional_emails payment_transactional_emails_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_transactional_emails
    ADD CONSTRAINT payment_transactional_emails_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: service_charges service_charges_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_charges
    ADD CONSTRAINT service_charges_pkey PRIMARY KEY (id);


--
-- Name: user_users user_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_users
    ADD CONSTRAINT user_users_pkey PRIMARY KEY (id);


--
-- Name: ussd_sms_tokens ussd_sms_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ussd_sms_tokens
    ADD CONSTRAINT ussd_sms_tokens_pkey PRIMARY KEY (id);


--
-- Name: versions versions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.versions
    ADD CONSTRAINT versions_pkey PRIMARY KEY (id);


--
-- Name: [:charge_config_index]; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "[:charge_config_index]" ON public.payment_service_charge_configs USING btree (payment_merchant_id, payment_payment_type_id);


--
-- Name: index_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_active_storage_attachments_on_blob_id ON public.active_storage_attachments USING btree (blob_id);


--
-- Name: index_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_active_storage_attachments_uniqueness ON public.active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_active_storage_blobs_on_key ON public.active_storage_blobs USING btree (key);


--
-- Name: index_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_active_storage_variant_records_uniqueness ON public.active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: index_gateway_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_gateway_merchant_id ON public.payment_gateways_merchants USING btree (gateway_id, merchant_id);


--
-- Name: index_merchant_gateway_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_merchant_gateway_id ON public.payment_gateways_merchants USING btree (merchant_id, gateway_id);


--
-- Name: index_payment_deposits_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_deposits_on_payment_merchant_id ON public.payment_deposits USING btree (payment_merchant_id);


--
-- Name: index_payment_form_themes_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_form_themes_on_payment_merchant_id ON public.payment_form_themes USING btree (payment_merchant_id);


--
-- Name: index_payment_gateways_on_code_and_gateway_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_payment_gateways_on_code_and_gateway_type ON public.payment_gateways USING btree (code, gateway_type);


--
-- Name: index_payment_line_items_on_request_log_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_line_items_on_request_log_id ON public.payment_line_items USING btree (request_log_id);


--
-- Name: index_payment_merchant_configs_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_merchant_configs_on_payment_merchant_id ON public.payment_merchant_configs USING btree (payment_merchant_id);


--
-- Name: index_payment_merchants_on_public_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_merchants_on_public_id ON public.payment_merchants USING btree (public_id);


--
-- Name: index_payment_merchants_on_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_merchants_on_token ON public.payment_merchants USING btree (token);


--
-- Name: index_payment_merchants_on_user_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_merchants_on_user_user_id ON public.payment_merchants USING btree (user_user_id);


--
-- Name: index_payment_payout_charges_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_payout_charges_on_payment_merchant_id ON public.payment_payout_charges USING btree (payment_merchant_id);


--
-- Name: index_payment_payouts_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_payouts_on_payment_merchant_id ON public.payment_payouts USING btree (payment_merchant_id);


--
-- Name: index_payment_payouts_on_public_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_payouts_on_public_id ON public.payment_payouts USING btree (public_id);


--
-- Name: index_payment_payouts_on_reference_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_payouts_on_reference_number ON public.payment_payouts USING btree (reference_number);


--
-- Name: index_payment_request_logs_on_internal_ref; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_request_logs_on_internal_ref ON public.payment_request_logs USING btree (internal_ref);


--
-- Name: index_payment_request_logs_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_request_logs_on_payment_merchant_id ON public.payment_request_logs USING btree (payment_merchant_id);


--
-- Name: index_payment_request_logs_on_payment_payout_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_request_logs_on_payment_payout_id ON public.payment_request_logs USING btree (payment_payout_id);


--
-- Name: index_payment_request_logs_on_payment_source_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_request_logs_on_payment_source_number ON public.payment_request_logs USING btree (payment_source_number);


--
-- Name: index_payment_request_logs_on_payment_subscription_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_request_logs_on_payment_subscription_id ON public.payment_request_logs USING btree (payment_subscription_id);


--
-- Name: index_payment_request_logs_on_reference_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_request_logs_on_reference_number ON public.payment_request_logs USING btree (reference_number);


--
-- Name: index_payment_request_logs_on_transaction_uuid; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_request_logs_on_transaction_uuid ON public.payment_request_logs USING btree (transaction_uuid);


--
-- Name: index_payment_service_charge_configs_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_service_charge_configs_on_payment_merchant_id ON public.payment_service_charge_configs USING btree (payment_merchant_id);


--
-- Name: index_payment_service_charge_configs_on_payment_payment_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_service_charge_configs_on_payment_payment_type_id ON public.payment_service_charge_configs USING btree (payment_payment_type_id);


--
-- Name: index_payment_subscriptions_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_subscriptions_on_payment_merchant_id ON public.payment_subscriptions USING btree (payment_merchant_id);


--
-- Name: index_payment_subscriptions_on_public_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_subscriptions_on_public_id ON public.payment_subscriptions USING btree (public_id);


--
-- Name: index_payment_subscriptions_on_subscription_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_subscriptions_on_subscription_token ON public.payment_subscriptions USING btree (subscription_token);


--
-- Name: index_payment_transactional_emails_on_user_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_payment_transactional_emails_on_user_user_id ON public.payment_transactional_emails USING btree (user_user_id);


--
-- Name: index_service_charges_on_payment_merchant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_service_charges_on_payment_merchant_id ON public.service_charges USING btree (payment_merchant_id);


--
-- Name: index_user_users_on_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_user_users_on_email ON public.user_users USING btree (email);


--
-- Name: index_user_users_on_reset_password_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_user_users_on_reset_password_token ON public.user_users USING btree (reset_password_token);


--
-- Name: index_versions_on_item_type_and_item_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_versions_on_item_type_and_item_id ON public.versions USING btree (item_type, item_id);


--
-- Name: payment_transactional_emails_emailable_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX payment_transactional_emails_emailable_id ON public.payment_transactional_emails USING btree (emailable_type, emailable_id);


--
-- Name: payment_form_themes fk_rails_09a1da84de; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_form_themes
    ADD CONSTRAINT fk_rails_09a1da84de FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- Name: payment_service_charge_configs fk_rails_239f1f2e36; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_service_charge_configs
    ADD CONSTRAINT fk_rails_239f1f2e36 FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- Name: payment_subscriptions fk_rails_3164fd54b3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_subscriptions
    ADD CONSTRAINT fk_rails_3164fd54b3 FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- Name: service_charges fk_rails_36d8ac8ab3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_charges
    ADD CONSTRAINT fk_rails_36d8ac8ab3 FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- Name: payment_transactional_emails fk_rails_49ac1327a1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_transactional_emails
    ADD CONSTRAINT fk_rails_49ac1327a1 FOREIGN KEY (user_user_id) REFERENCES public.user_users(id);


--
-- Name: payment_deposits fk_rails_75b031fe81; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_deposits
    ADD CONSTRAINT fk_rails_75b031fe81 FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- Name: payment_payout_charges fk_rails_85a4abbd25; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_payout_charges
    ADD CONSTRAINT fk_rails_85a4abbd25 FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- Name: payment_merchants fk_rails_986c8b724b; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_merchants
    ADD CONSTRAINT fk_rails_986c8b724b FOREIGN KEY (user_user_id) REFERENCES public.user_users(id);


--
-- Name: active_storage_variant_records fk_rails_993965df05; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT fk_rails_993965df05 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: payment_request_logs fk_rails_9e9b85719a; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_request_logs
    ADD CONSTRAINT fk_rails_9e9b85719a FOREIGN KEY (payment_payout_id) REFERENCES public.payment_payouts(id);


--
-- Name: payment_request_logs fk_rails_ba60788872; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_request_logs
    ADD CONSTRAINT fk_rails_ba60788872 FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- Name: payment_request_logs fk_rails_ba90702c97; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_request_logs
    ADD CONSTRAINT fk_rails_ba90702c97 FOREIGN KEY (payment_subscription_id) REFERENCES public.payment_subscriptions(id);


--
-- Name: active_storage_attachments fk_rails_c3b3935057; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT fk_rails_c3b3935057 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: payment_service_charge_configs fk_rails_e47b4fc5cf; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_service_charge_configs
    ADD CONSTRAINT fk_rails_e47b4fc5cf FOREIGN KEY (payment_payment_type_id) REFERENCES public.payment_payment_types(id);


--
-- Name: payment_merchant_configs fk_rails_f0ff18e687; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_merchant_configs
    ADD CONSTRAINT fk_rails_f0ff18e687 FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- Name: payment_payouts fk_rails_f34f0dd078; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_payouts
    ADD CONSTRAINT fk_rails_f34f0dd078 FOREIGN KEY (payment_merchant_id) REFERENCES public.payment_merchants(id);


--
-- PostgreSQL database dump complete
--

