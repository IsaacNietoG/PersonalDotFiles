(setq doom-theme 'doom-one)
(setq display-line-numbers-type t)
(set-frame-parameter (selected-frame) 'alpha '(95 95))
(add-to-list 'default-frame-alist '(alpha 95 95))
(setq org-directory "~/org/")
(setq org-agenda-files '("~/Documents/agendaORG"))
(setq org-agenda-skip-deadline-prewarning-if-scheduled 'pre-scheduled)
(setq org-deadline-warning-days 14)
(setq org-agenda-skip-scheduled-if-done t
      org-agenda-skip-deadline-if-done t
      org-agenda-skip-timestamp-if-done t)
(after! org
  (setq org-startup-folded t))
(setq org-use-fast-todo-selection t)
(setq org-todo-keywords
   '((sequence "TODO(t)" "NEXT(n)" "PROJ(p)" "|" "DONE(d)")
	 (sequence "TASK(T)")
	 (sequence "WAITING(w@/!)" "INACTIVE(i)" "SOMEDAY(s)" "|" "CANCELLED(c@/!)")))

(setq org-todo-keyword-faces
      '(("TODO" :foreground "red" :weight bold)
	    ("TASK" :foreground "#5C888B" :weight bold)
	    ("NEXT" :foreground "blue" :weight bold)
	    ("PROJ" :foreground "magenta" :weight bold)
	    ("DONE" :foreground "forest green" :weight bold)
	    ("WAITING" :foreground "orange" :weight bold)
	    ("INACTIVE" :foreground "magenta" :weight bold)
	    ("SOMEDAY" :foreground "cyan" :weight bold)
	    ("CANCELLED" :foreground "forest green" :weight bold)))
(setq org-log-into-drawer t)
(after! org
  (require 'org-edna)
  (org-edna-mode 1))

(setq +latex-viewers '(okular))
 (org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp . t)
   (go . t)
   (haskell . t)
   (sql . t)
   ))
(setq org-startup-with-inline-images t)

(after! org-download
    (setq org-download-method 'directory)
    (setq org-download-image-dir (concat (file-name-sans-extension (buffer-file-name)) "-img"))
    (setq org-download-image-org-width 600)
    (setq org-download-link-format "[[file:%s]]\n"
          org-download-abbreviate-filename-function #'file-relative-name)
    (setq org-download-link-format-function #'org-download-link-format-function-default))

(use-package! ansi-color
  :commands (ansi-color-apply-on-region))

(after! org
  (require 'ansi-color)
  (setq ansi-color-apply-face-function #'ansi-color-apply-overlay-face)
  (defun my/org-ansi-colorize-all-results ()
    (interactive)
    (save-excursion
      (goto-char (point-min))
      (while (re-search-forward org-babel-result-regexp nil t)
        (let ((beg (match-beginning 0))
              (end (org-babel-result-end))
              (ansi-color-context-region nil))
          (ansi-color-apply-on-region beg end)))))
  
  (add-hook 'org-babel-after-execute-hook #'my/org-ansi-colorize-all-results)
  (add-hook 'org-mode-hook #'my/org-ansi-colorize-all-results)
  (defun my/org-export-ansi-to-faces (_backend)
    (require 'htmlize)
    (my/org-ansi-colorize-all-results)
    (dolist (ov (overlays-in (point-min) (point-max)))
      (when-let ((face (overlay-get ov 'face)))
        (put-text-property (overlay-start ov) (overlay-end ov) 'face face))))
  
  (add-hook 'org-export-before-processing-functions #'my/org-export-ansi-to-faces))

(use-package! gptel
  :config
  (setq gptel-backend
        (gptel-make-openai "Groq"
          :host "api.groq.com"
          :endpoint "/openai/v1/chat/completions"
          :stream t
          :key (lambda () 
       (with-temp-buffer
         (insert-file-contents "~/.groq-secret")
         (if (string-match "export GROQ_API_KEY=\"\\(.*\\)\"" (buffer-string))
             (match-string 1 (buffer-string))
           (string-trim (buffer-string)))))
          :models '(llama-3.3-70b-versatile
                    llama-3.1-8b-instant
                    mixtral-8x7b-32768)))

  ;; 2. Establecer el modelo por defecto
  (setq gptel-model 'llama-3.3-70b-versatile))

(setq gptel-context-restrict-to-project-files 'nil)

(map! :leader
      :prefix "l" ; "l" de LLM
      :desc "Gptel Menu" "l" #'gptel-menu
      :desc "Gptel Send" "s" #'gptel-send
      :desc "Gptel Chat" "c" #'gptel)

(use-package! copilot
  :hook (prog-mode . copilot-mode)
  :bind (:map copilot-completion-map
              ("<tab>" . 'copilot-accept-completion)
              ("TAB" . 'copilot-accept-completion)
              ("C-TAB" . 'copilot-accept-completion-by-word)
              ("C-<tab>" . 'copilot-accept-completion-by-word)))
