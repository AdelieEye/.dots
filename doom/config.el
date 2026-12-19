(setq doom-theme 'base16-black-metal-gorgoroth)
(setq doom-font (font-spec :family "JetBrainsMono" :size 14))
(setq display-line-numbers-type 'relative)

(setq scroll-margin 10)
(setq-default tab-width 4)
(setq evil-shift-width 4)

(setq org-directory "~/org/"
      org-agenda-files '("~/org/"))

(after! org-modern
  (setq org-modern-star 'fold)
  (setq org-modern-fold-stars
        '(("▓ℏ" . "▓")
          ("▓℣" . "▒")
          ("▓ℵ" . "░")
          ("▶" . "▼")
          ("▷" . "▽"))))

(after! org
  (dolist (face '((org-level-1 . 1.5)
                  (org-level-2 . 1.3)
                  (org-level-3 . 1.2)
                  (org-level-4 . 1.1)))
    (set-face-attribute (car face) nil :height (cdr face) :weight 'bold)))

(after! hl-todo
  (setq hl-todo-keyword-faces
        `(("TODO"  . (:foreground "#1c1f24" :background "#ECBE7B" :weight bold))
          ("FIXME" . (:foreground "#1c1f24" :background "#ff6c6b" :weight bold))
          ("HACK"  . (:foreground "#1c1f24" :background "#da8548" :weight bold))
          ("NOTE"  . (:foreground "#1c1f24" :background "#98be65" :weight bold))
          ("DEPRECATED" . (:foreground "#1c1f24" :background "#a9a1e1" :weight bold)))))

(custom-set-faces!
  '(diff-hl-insert :foreground "#98c379" :background "#98c379")
  '(diff-hl-change :foreground "#e5c07b" :background "#e5c07b")
  '(diff-hl-delete :foreground "#e06c75" :background "#e06c75"))

(use-package! awesome-tray
  :config
  (setq awesome-tray-active-modules
        '("file-path" "buffer-name" "git" "mode-name" "battery" "date"))
  (awesome-tray-mode 1))

(add-hook 'after-change-major-mode-hook
          (lambda ()
            (setq mode-line-format nil)))

(setq fancy-splash-image "~/.wallp.jpg")
(remove-hook '+dashboard-functions #'+dashboard-widget-shortmenu)
(add-hook! '+dashboard-functions :append
  (+dashboard-insert "A New Day!"))

(use-package! inhibit-mouse
  :config
  (inhibit-mouse-mode 1))

(after! avy
  (setq avy-keys '(?n ?r ?t ?s ?h ?a ?e ?i)))

(add-hook 'eglot-managed-mode-hook
          (lambda () (eglot-inlay-hints-mode -1)))

(use-package magit-todos
  :after magit
  :config (magit-todos-mode 1))
