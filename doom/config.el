(setq doom-theme 'base16-black-metal-gorgoroth)
(setq display-line-numbers-type 'relative)
(setq org-directory "~/org/"
      org-agenda-files '("~/org/"))

(use-package! awesome-tray
  :config
  (setq awesome-tray-active-modules
        '("file-path" "mode-name" "battery" "date"))
  (awesome-tray-mode 1))

(add-hook 'after-change-major-mode-hook
          (lambda ()
            (setq mode-line-format nil)))

(use-package! inhibit-mouse
  :config
  (inhibit-mouse-mode 1))

(use-package! zoom
  :config
  (zoom-mode 1))

(after! avy
  (setq avy-keys '(?n ?r ?t ?s ?h ?a ?e ?i)))

(setq doom-font (font-spec :family "JetBrainsMono" :size 14))

(add-hook 'eglot-managed-mode-hook
          (lambda () (eglot-inlay-hints-mode -1)))

(use-package magit-todos
  :after magit
  :config (magit-todos-mode 1))

(global-display-fill-column-indicator-mode t)
(setq scroll-margin 10)
(setq-default tab-width 4)
(setq evil-shift-width 4)
(custom-set-faces!
  '(diff-hl-insert :foreground "#98c379" :background "#98c379")
  '(diff-hl-change :foreground "#e5c07b" :background "#e5c07b")
  '(diff-hl-delete :foreground "#e06c75" :background "#e06c75"))

(setq fancy-splash-image "~/.wallp.jpg")
(remove-hook '+dashboard-functions #'+dashboard-widget-shortmenu)
(add-hook! '+dashboard-functions :append
  (+dashboard-insert "A New Day!"))
