;;; .emacs_secrets.el --- Local-only secrets, NOT checked in -*- lexical-binding: t; -*-

;; Loaded by ~/Dotfiles/doom/config.org if present.
;; Pulls secrets from `pass' (password-store) at startup so no plaintext
;; secrets sit in this file. Keep this file out of any git repository.

(require 'auth-source-pass)
(auth-source-pass-enable)

(defun my/pass (entry)
  "Return the password for ENTRY in pass, or empty string if missing."
  (or (ignore-errors
        (auth-source-pass-get 'secret entry))
      ""))

;; --- Jira / Atlassian ---
(setenv "JIRA_URL"      (my/pass "jira/url"))
(setenv "JIRA_USERNAME" (my/pass "jira/username"))
(setenv "JIRA_TOKEN"    (my/pass "jira/token"))

;; --- Azure OpenAI (gptel ST Azure backend + aider/aidermacs) ---
(setenv "GPTEL_AZURE_HOST"      (my/pass "azure/base-url"))   ;; bare host, no scheme
(setenv "AZURE_OPENAI_API_KEY"  (my/pass "azure/api-key"))
(setenv "AZURE_OPENAI_API_BASE" (concat "https://" (my/pass "azure/base-url")))
(setenv "AZURE_OPENAI_API_VERSION" (my/pass "azure/api-version"))

;;; .emacs_secrets.el ends here
