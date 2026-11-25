;; -*- no-byte-compile: t; -*-
;;; $DOOMDIR/packages.el
(package! ag)
(package! aider)
(package! aidermacs)
(package! beads
  :recipe (:host github :repo "ChristianTietze/beads.el"
           :files ("lisp/*.el")))
(package! chocolate-theme)
(package! compat)
(package! copilot)
(package! copilot-chat)
(package! claude-code-ide
  :recipe (:host github :repo "manzaltu/claude-code-ide.el"))
(package! cyberpunk-theme)
(package! d2-mode)
(package! dap-mode)
(package! dash)
(package! dbt-mode
  ;; dbt-mode tags its polymode macro calls (define-hostmode, etc.) with
  ;; ;;;###autoload. Those macros come from polymode, but the generated
  ;; autoloads file is loaded before polymode, causing
  ;; `void-function (define-hostmode)'. Skip autoload generation and load it
  ;; lazily from config instead (which `require's polymode properly).
  :recipe (:host github :repo "CyberShadow/dbt-mode"
           :build (:not autoloads)))
(package! dimmer
  :recipe (:host github :repo "gonewest818/dimmer.el"))
(package! docker)
(package! eca :recipe (:host github :repo "editor-code-assistant/eca-emacs" :files ("*.el")))
(package! ement
  :recipe (:host github :repo "alphapapa/ement.el"))
(package! evedel)
(package! exec-path-from-shell)
(package! feature-mode)
(package! fill-column-indicator)
(package! flx)
(package! flx-ido)
(package! go-add-tags)
(package! go-gen-test)
(package! go-guru)
(package! go-tag)
(package! gore-mode)
(package! gorepl-mode)
(package! gotest)
(package! gptel)
(package! graphql-mode)
(package! helm-cmd-t)
(package! htmlize)
(package! ido-vertical-mode)
(package! jira)
(package! json-navigator)
(package! jupyter)
(package! key-chord)
(package! khoj)
(package! mcp)
(package! mermaid-mode)
(package! nvm)
(package! ob-aider)
(package! ob-html-chrome)
;; (package! ob-ipython)
(package! ob-mermaid)
(package! ob-restclient)
(package! opencode
  :recipe (:host codeberg :repo "sczi/opencode.el"))
(package! org-contrib)
(package! org-download)
(package! org-drawio)
(package! org-emms)
(package! org-excalidraw
  :recipe (:host github :repo "wdavew/org-excalidraw"))
(package! org-inline-pdf)
(package! org-journal)
(package! org-logseq
  :recipe (:host github :repo "llcc/org-logseq"))
(package! org-pdftools)
(package! org-present)
(package! org-projectile)
(package! org-super-agenda)
(package! osc)
(package! ox-jira)
(package! ox-pandoc)
(package! ox-reveal)
(package! ox-rss)
(package! package-lint)
(package! pcsv)
(package! pdf-tools)
(package! pi-coding-agent)
(package! pi :recipe (:host github :repo "localredhead/pi.el" :files ("*.el")))
(package! plz
  :recipe (:host github :repo "alphapapa/plz.el"))
(package! s)
(package! scrot
  :recipe (:host github :repo "dakra/scrot.el"))
(package! slime)
(package! speechd-el)
(package! speed-type)
(package! spinner)
(package! ssh)
(package! ssh-agency)
(package! ssh-config-mode)
(package! ssh-tunnels)
(package! starhugger
  :recipe (:host gitlab :repo "daanturo/starhugger.el" :files (:defaults "*.py")))
(package! stock-tracker)
(package! tabby-mode)
(package! transient)
(package! uv-mode)
(package! vale-mode)
(package! verb)
(package! whisper
  :recipe (:host github :repo "natrys/whisper.el" :branch "master"))

;; To install a package
;;
;;   1. Declare them here in a `package!' statement,
;;   2. Run 'doom sync' in the shell,
;;   3. Restart Emacs.
;;
;; Use 'C-h f package\!' to look up documentation for the `package!' macro.


;; To install SOME-PACKAGE from MELPA, ELPA or emacsmirror:
;; (package! some-package)

;; To install a package directly from a remote git repo, you must specify a
;; `:recipe'. You'll find documentation on what `:recipe' accepts here:
;; https://github.com/radian-software/straight.el#the-recipe-format
;; (package! another-package
;;   :recipe (:host github :repo "username/repo"))

;; If the package you are trying to install does not contain a PACKAGENAME.el
;; file, or is located in a subdirectory of the repo, you'll need to specify
;; `:files' in the `:recipe':
;; (package! this-package
;;   :recipe (:host github :repo "username/repo"
;;            :files ("some-file.el" "src/lisp/*.el")))

;; If you'd like to disable a package included with Doom, you can do so here
;; with the `:disable' property:
;; (package! builtin-package :disable t)

;; You can override the recipe of a built in package without having to specify
;; all the properties for `:recipe'. These will inherit the rest of its recipe
;; from Doom or MELPA/ELPA/Emacsmirror:
;; (package! builtin-package :recipe (:nonrecursive t))
;; (package! builtin-package-2 :recipe (:repo "myfork/package"))

;; Specify a `:branch' to install a package from a particular branch or tag.
;; This is required for some packages whose default branch isn't 'master' (which
;; our package manager can't deal with; see radian-software/straight.el#279)
;; (package! builtin-package :recipe (:branch "develop"))

;; Use `:pin' to specify a particular commit to install.
;; (package! builtin-package :pin "1a2b3c4d5e")


;; Doom's packages are pinned to a specific commit and updated from release to
;; release. The `unpin!' macro allows you to unpin single packages...
;; (unpin! pinned-package)
;; ...or multiple packages
;; (unpin! pinned-package another-pinned-package)
;; ...Or *all* packages (NOT RECOMMENDED; will likely break things)
;; (unpin! t)
