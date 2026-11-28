# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.2].define(version: 2026_11_28_070725) do
  create_table "action_mailbox_inbound_emails", force: :cascade do |t|
    t.integer "status", null: false
    t.string "message_id", null: false
    t.string "message_checksum", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["message_id", "message_checksum"], name: "index_action_mailbox_inbound_emails_uniqueness", unique: true
  end

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "record_type"
    t.integer "record_id"
    t.string "body"
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
    t.index ["record_type", "record_id"], name: "index_action_text_rich_texts_on_record"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "record_type"
    t.integer "record_id"
    t.integer "blob_id"
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id"], name: "index_active_storage_attachments_on_record"
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.json "metadata"
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.integer "byte_size", null: false
    t.string "checksum"
    t.string "service_name", null: false
    t.datetime "created_at", null: false
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.integer "blob_id"
    t.string "variation_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blob_id"], name: "index_active_storage_variant_records_on_blob_id"
  end

  create_table "auth_app_views", force: :cascade do |t|
    t.integer "app_id"
    t.string "session_id"
    t.datetime "view_at"
    t.boolean "starred"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id"], name: "index_auth_app_views_on_app_id"
  end

  create_table "auth_apps", force: :cascade do |t|
    t.integer "creator_id"
    t.string "name"
    t.string "appid"
    t.string "key"
    t.string "host"
    t.string "note"
    t.boolean "enabled"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["creator_id"], name: "index_auth_apps_on_creator_id"
  end

  create_table "auth_oauth_users", force: :cascade do |t|
    t.integer "user_id"
    t.integer "organ_id"
    t.string "provider"
    t.string "type"
    t.string "uid"
    t.string "unionid"
    t.string "appid"
    t.string "app_name"
    t.string "name"
    t.string "avatar_url"
    t.string "state"
    t.string "access_token"
    t.datetime "expires_at"
    t.string "refresh_token"
    t.json "extra"
    t.string "identity"
    t.datetime "online_at"
    t.datetime "offline_at"
    t.boolean "confirmed"
    t.string "source"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_auth_oauth_users_on_organ_id"
    t.index ["type", "uid", "identity"], name: "index_auth_oauth_users_on_type_and_uid_and_identity", unique: true
    t.index ["user_id"], name: "index_auth_oauth_users_on_user_id"
  end

  create_table "auth_sessions", id: :string, force: :cascade do |t|
    t.integer "from_organ_id"
    t.integer "user_id"
    t.string "host"
    t.string "ip_address"
    t.string "user_agent"
    t.string "identity"
    t.datetime "expires_at"
    t.integer "access_counter"
    t.boolean "mock_user"
    t.string "business"
    t.string "appid"
    t.string "uid"
    t.string "session_id"
    t.datetime "online_at"
    t.datetime "offline_at"
    t.string "encrypted_token"
    t.string "auth_appid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["from_organ_id"], name: "index_auth_sessions_on_from_organ_id"
    t.index ["user_id"], name: "index_auth_sessions_on_user_id"
  end

  create_table "auth_user_invites", force: :cascade do |t|
    t.integer "user_id"
    t.integer "inviter_id"
    t.string "code"
    t.string "scene"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["inviter_id"], name: "index_auth_user_invites_on_inviter_id"
    t.index ["user_id"], name: "index_auth_user_invites_on_user_id"
  end

  create_table "auth_user_taggeds", force: :cascade do |t|
    t.integer "user_id"
    t.integer "user_tag_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_auth_user_taggeds_on_user_id"
    t.index ["user_tag_id"], name: "index_auth_user_taggeds_on_user_tag_id"
  end

  create_table "auth_user_tags", force: :cascade do |t|
    t.integer "organ_id"
    t.string "user_tagging_type"
    t.integer "user_tagging_id"
    t.string "name"
    t.integer "user_taggeds_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_auth_user_tags_on_organ_id"
    t.index ["user_tagging_type", "user_tagging_id"], name: "index_auth_user_tags_on_user_tagging"
  end

  create_table "auth_users", force: :cascade do |t|
    t.integer "cache_id"
    t.integer "mock_cache_id"
    t.string "name"
    t.string "password_digest"
    t.string "locale"
    t.string "timezone"
    t.datetime "last_login_at"
    t.string "last_login_ip"
    t.boolean "disabled"
    t.string "source"
    t.string "invite_code"
    t.boolean "admin"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cache_id"], name: "index_auth_users_on_cache_id"
    t.index ["mock_cache_id"], name: "index_auth_users_on_mock_cache_id"
  end

  create_table "auth_verify_tokens", force: :cascade do |t|
    t.string "type"
    t.string "token"
    t.datetime "expires_at"
    t.string "identity"
    t.integer "access_counter"
    t.string "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_acme_accounts", force: :cascade do |t|
    t.string "email"
    t.string "kid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_acme_domains", force: :cascade do |t|
    t.integer "acme_servicer_id"
    t.string "domain"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["acme_servicer_id"], name: "index_com_acme_domains_on_acme_servicer_id"
  end

  create_table "com_acme_identifiers", force: :cascade do |t|
    t.integer "acme_order_id"
    t.string "type"
    t.string "identifier"
    t.string "file_name"
    t.string "file_content"
    t.string "token"
    t.string "record_name"
    t.string "record_content"
    t.string "domain"
    t.string "domain_root"
    t.boolean "wildcard"
    t.string "url"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["acme_order_id"], name: "index_com_acme_identifiers_on_acme_order_id"
  end

  create_table "com_acme_orders", force: :cascade do |t|
    t.integer "acme_account_id"
    t.string "orderid"
    t.string "url"
    t.datetime "issued_at"
    t.datetime "expire_at"
    t.json "identifiers"
    t.string "sync_host"
    t.string "sync_path"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["acme_account_id"], name: "index_com_acme_orders_on_acme_account_id"
  end

  create_table "com_acme_servicers", force: :cascade do |t|
    t.string "type"
    t.string "key"
    t.string "secret"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_blob_defaults", force: :cascade do |t|
    t.string "record_class"
    t.string "name"
    t.string "macro"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_blob_pdfs", force: :cascade do |t|
    t.string "url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_blob_temps", force: :cascade do |t|
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_cache_lists", force: :cascade do |t|
    t.string "path"
    t.string "key"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_csps", force: :cascade do |t|
    t.string "document_uri"
    t.string "referrer"
    t.string "violated_directive"
    t.string "effective_directive"
    t.string "original_policy"
    t.string "disposition"
    t.string "blocked_uri"
    t.string "line_number"
    t.string "column_number"
    t.string "source_file"
    t.string "status_code"
    t.string "script_sample"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_detector_bots", force: :cascade do |t|
    t.integer "detector_id"
    t.string "type"
    t.string "hook_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["detector_id"], name: "index_com_detector_bots_on_detector_id"
  end

  create_table "com_detector_logs", force: :cascade do |t|
    t.integer "detector_id"
    t.string "error"
    t.string "type"
    t.string "status"
    t.string "body"
    t.datetime "started_at"
    t.integer "spend"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["detector_id"], name: "index_com_detector_logs_on_detector_id"
  end

  create_table "com_detectors", force: :cascade do |t|
    t.string "name"
    t.string "url"
    t.date "expire_on"
    t.string "note"
    t.boolean "enabled"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_err_bots", force: :cascade do |t|
    t.string "base_url"
    t.string "type"
    t.string "hook_key"
    t.string "hook_url"
    t.boolean "first_time"
    t.string "secret"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_err_notices", force: :cascade do |t|
    t.integer "err_bot_id"
    t.string "controller_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["err_bot_id"], name: "index_com_err_notices_on_err_bot_id"
  end

  create_table "com_err_summaries", force: :cascade do |t|
    t.string "controller_name"
    t.string "action_name"
    t.string "exception_object"
    t.integer "errs_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_errs", force: :cascade do |t|
    t.string "path"
    t.string "controller_name"
    t.string "action_name"
    t.string "exception"
    t.string "exception_object"
    t.json "exception_backtrace"
    t.json "params"
    t.json "headers"
    t.json "cookie"
    t.json "session"
    t.string "ip"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_filter_columns", force: :cascade do |t|
    t.integer "filter_id"
    t.string "column"
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["filter_id"], name: "index_com_filter_columns_on_filter_id"
  end

  create_table "com_filters", force: :cascade do |t|
    t.integer "organ_id"
    t.string "controller_path", null: false
    t.string "action_name"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["controller_path", "action_name"], name: "index_com_filters_on_controller_path_and_action_name"
    t.index ["organ_id"], name: "index_com_filters_on_organ_id"
  end

  create_table "com_infos", force: :cascade do |t|
    t.string "code"
    t.string "value"
    t.string "version"
    t.string "platform"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_ssh_keys", force: :cascade do |t|
    t.integer "user_id"
    t.string "host"
    t.string "ssh_user"
    t.string "private_key"
    t.string "public_key"
    t.string "fingerprint"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_com_ssh_keys_on_user_id"
  end

  create_table "com_state_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "com/state_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_com_state_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_com_state_hierarchies_on_descendant_id"
  end

  create_table "com_states", id: :string, force: :cascade do |t|
    t.integer "user_id"
    t.integer "organ_id"
    t.string "parent_id"
    t.string "host"
    t.string "path"
    t.string "controller_path"
    t.string "action_name"
    t.string "request_method"
    t.string "referer"
    t.json "params"
    t.json "body"
    t.json "cookie"
    t.string "session_id"
    t.json "session"
    t.string "auth_token"
    t.boolean "destroyable"
    t.boolean "skip_back"
    t.json "parent_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_com_states_on_organ_id"
    t.index ["user_id"], name: "index_com_states_on_user_id"
  end

  create_table "debug_manies", force: :cascade do |t|
    t.integer "one_id"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["one_id"], name: "index_debug_manies_on_one_id"
  end

  create_table "debug_muches", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "debug_ones", force: :cascade do |t|
    t.string "name"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "debug_throughs", force: :cascade do |t|
    t.integer "many_id"
    t.integer "much_id"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["many_id"], name: "index_debug_throughs_on_many_id"
    t.index ["much_id"], name: "index_debug_throughs_on_much_id"
  end

  create_table "doc_maps", force: :cascade do |t|
    t.string "name"
    t.string "xx"
    t.json "mappings"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "doc_subjects", force: :cascade do |t|
    t.string "markdown"
    t.string "title"
    t.string "html"
    t.string "name"
    t.string "controller_path"
    t.string "action_name"
    t.json "path_params"
    t.json "request_params"
    t.json "request_comments"
    t.json "request_headers"
    t.string "request_type"
    t.json "request_body"
    t.integer "response_status"
    t.json "response_headers"
    t.string "response_type"
    t.json "response_body"
    t.json "response_comments"
    t.string "note"
    t.datetime "synced_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "form_examples", force: :cascade do |t|
    t.string "text"
    t.string "textarea"
    t.boolean "checkbox"
    t.boolean "radio"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_queries", force: :cascade do |t|
    t.string "uuid"
    t.string "commit_uuid"
    t.string "name"
    t.boolean "async"
    t.string "sql"
    t.float "duration"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_query_dailies", force: :cascade do |t|
    t.integer "year"
    t.integer "month"
    t.integer "day"
    t.date "date"
    t.string "year_month"
    t.string "identifier"
    t.float "duration_avg"
    t.float "duration_max"
    t.float "duration_min"
    t.integer "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_request_dailies", force: :cascade do |t|
    t.integer "year"
    t.integer "month"
    t.integer "day"
    t.date "date"
    t.string "year_month"
    t.string "identifier"
    t.float "duration_avg"
    t.float "duration_max"
    t.float "duration_min"
    t.integer "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_request_weeklies", force: :cascade do |t|
    t.integer "year"
    t.integer "cweek"
    t.string "identifier"
    t.float "duration_avg"
    t.float "duration_max"
    t.float "duration_min"
    t.integer "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_requests", force: :cascade do |t|
    t.string "uuid"
    t.string "path"
    t.string "controller_name"
    t.string "action_name"
    t.json "params"
    t.json "headers"
    t.json "cookie"
    t.json "session"
    t.string "ip"
    t.string "session_id"
    t.string "format"
    t.string "commit_uuid"
    t.integer "status"
    t.integer "duration"
    t.float "view_duration"
    t.float "db_duration"
    t.integer "query_count"
    t.integer "query_cached_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_summary_dailies", force: :cascade do |t|
    t.integer "year"
    t.integer "month"
    t.integer "day"
    t.date "date"
    t.string "year_month"
    t.float "duration_avg"
    t.float "duration_max"
    t.float "duration_min"
    t.integer "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_actions", force: :cascade do |t|
    t.string "namespace_identifier", null: false
    t.string "business_identifier", null: false
    t.string "controller_path", null: false
    t.string "controller_name", null: false
    t.string "action_name", null: false
    t.string "identifier"
    t.string "path"
    t.string "verb"
    t.integer "position"
    t.boolean "landmark"
    t.datetime "synced_at"
    t.boolean "testable"
    t.string "request_as"
    t.json "required_parts"
    t.string "operation"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_businesses", force: :cascade do |t|
    t.string "name"
    t.string "identifier", null: false
    t.integer "position"
    t.datetime "synced_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_columns", force: :cascade do |t|
    t.string "record_name"
    t.string "column_name"
    t.string "sql_type"
    t.string "column_type"
    t.integer "column_limit"
    t.string "comment"
    t.boolean "defined_db"
    t.boolean "defined_model"
    t.boolean "belongs_enable"
    t.string "belongs_table"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_controllers", force: :cascade do |t|
    t.string "namespace_identifier", null: false
    t.string "business_identifier", null: false
    t.string "controller_path", null: false
    t.string "controller_name", null: false
    t.datetime "synced_at"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_namespaces", force: :cascade do |t|
    t.string "name"
    t.string "identifier", null: false
    t.boolean "verify_organ"
    t.boolean "verify_member"
    t.boolean "verify_user"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_operations", force: :cascade do |t|
    t.string "action_name"
    t.string "operation"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_records", force: :cascade do |t|
    t.string "name"
    t.string "record_name"
    t.string "table_name"
    t.string "description"
    t.boolean "defined_db"
    t.boolean "customizable"
    t.string "business_identifier"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "mqtt_acl", force: :cascade do |t|
    t.string "username"
    t.string "permission"
    t.string "action"
    t.string "topic"
    t.string "ip"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "mqtt_user", force: :cascade do |t|
    t.string "username"
    t.string "ip"
    t.string "password_hash"
    t.string "password"
    t.string "note"
    t.boolean "is_superuser"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "print_errs", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "err_msg"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_print_errs_on_organ_id"
  end

  create_table "print_mqtt_apps", force: :cascade do |t|
    t.string "key"
    t.string "secret"
    t.string "base_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "print_printer_aims", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "printer_id"
    t.string "aim"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_print_printer_aims_on_organ_id"
    t.index ["printer_id"], name: "index_print_printer_aims_on_printer_id"
  end

  create_table "print_printer_logs", force: :cascade do |t|
    t.integer "printer_id"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["printer_id"], name: "index_print_printer_logs_on_printer_id"
  end

  create_table "print_printers", force: :cascade do |t|
    t.string "dev_network"
    t.string "dev_ip"
    t.boolean "online"
    t.datetime "registered_at"
    t.datetime "authorized_at"
    t.datetime "ready_at"
    t.datetime "offline_at"
    t.datetime "except_at"
    t.string "username"
    t.string "password"
    t.string "bluetooth_addr"
    t.string "type"
    t.string "name"
    t.string "dev_imei"
    t.string "dev_vendor"
    t.string "dev_tel"
    t.string "dev_spec"
    t.boolean "dev_cut"
    t.boolean "dev_step"
    t.string "dev_desc"
    t.string "dev_version"
    t.string "dev_type"
    t.string "dev_cut_type"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "print_tasks", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "template_id"
    t.integer "printer_id"
    t.json "payload"
    t.string "gid"
    t.string "type"
    t.string "aim"
    t.string "uid"
    t.datetime "print_at"
    t.datetime "completed_at"
    t.string "raw"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_print_tasks_on_organ_id"
    t.index ["printer_id"], name: "index_print_tasks_on_printer_id"
    t.index ["template_id"], name: "index_print_tasks_on_template_id"
  end

  create_table "print_template_items", force: :cascade do |t|
    t.integer "template_id"
    t.string "unit"
    t.string "kind"
    t.string "type"
    t.string "name"
    t.string "code"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_id"], name: "index_print_template_items_on_template_id"
  end

  create_table "print_template_table_items", force: :cascade do |t|
    t.integer "template_table_id"
    t.string "name"
    t.integer "width"
    t.string "prefix"
    t.string "suffix"
    t.integer "position"
    t.string "input"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_table_id"], name: "index_print_template_table_items_on_template_table_id"
  end

  create_table "print_templates", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "spec"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_print_templates_on_organ_id"
  end

  create_table "roled_cache_roles", force: :cascade do |t|
    t.integer "role_id"
    t.integer "cache_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cache_id"], name: "index_roled_cache_roles_on_cache_id"
    t.index ["role_id"], name: "index_roled_cache_roles_on_role_id"
  end

  create_table "roled_caches", force: :cascade do |t|
    t.string "str_role_ids"
    t.json "roles_arr"
    t.json "role_hash"
    t.json "business_hash"
    t.string "who_type"
    t.boolean "mock"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "roled_menus", force: :cascade do |t|
    t.integer "role_id"
    t.string "controller_path"
    t.string "action_name"
    t.string "identifier"
    t.string "icon"
    t.integer "position"
    t.string "namespace"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_menus_on_role_id"
  end

  create_table "roled_role_rules", force: :cascade do |t|
    t.integer "role_id"
    t.string "business_identifier"
    t.string "namespace_identifier"
    t.string "controller_path"
    t.string "action_name"
    t.string "identifier"
    t.string "params_name"
    t.string "params_identifier"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_role_rules_on_role_id"
  end

  create_table "roled_role_types", force: :cascade do |t|
    t.integer "role_id"
    t.string "who_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_role_types_on_role_id"
  end

  create_table "roled_role_whos", force: :cascade do |t|
    t.integer "role_id"
    t.string "who_type"
    t.integer "who_id"
    t.boolean "mock"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_role_whos_on_role_id"
    t.index ["who_type", "who_id"], name: "index_roled_role_whos_on_who"
  end

  create_table "roled_roles", force: :cascade do |t|
    t.string "name"
    t.string "tip"
    t.string "description"
    t.boolean "visible"
    t.json "role_hash"
    t.json "business_hash"
    t.string "subdomain"
    t.string "with_mock_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "roled_tabs", force: :cascade do |t|
    t.integer "role_id"
    t.string "name"
    t.string "path"
    t.string "icon"
    t.integer "position"
    t.string "namespace"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_tabs_on_role_id"
  end

  create_table "solid_queue_job_counter_caches", force: :cascade do |t|
    t.date "begin_on"
    t.date "end_on"
    t.string "note"
    t.integer "count"
    t.json "values"
    t.date "today"
    t.string "today_begin_id"
    t.integer "version"
    t.integer "counter_years_count"
    t.integer "counter_months_count"
    t.integer "counter_days_count"
    t.string "queue_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "statis_counter_days", force: :cascade do |t|
    t.string "config_type"
    t.integer "config_id"
    t.integer "count"
    t.json "values"
    t.string "version"
    t.integer "year"
    t.integer "month"
    t.integer "day"
    t.date "date"
    t.string "year_month"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["config_type", "config_id"], name: "index_statis_counter_days_on_config"
  end

  create_table "statis_counter_months", force: :cascade do |t|
    t.string "config_type"
    t.integer "config_id"
    t.integer "count"
    t.json "values"
    t.string "version"
    t.integer "year"
    t.integer "month"
    t.string "year_month"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["config_type", "config_id"], name: "index_statis_counter_months_on_config"
  end

  create_table "statis_counter_years", force: :cascade do |t|
    t.string "config_type"
    t.integer "config_id"
    t.integer "count"
    t.json "values"
    t.string "version"
    t.integer "year"
    t.date "begin_on"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["config_type", "config_id"], name: "index_statis_counter_years_on_config"
  end
end
