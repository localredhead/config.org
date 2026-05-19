;;; ui/focus-window/init.el -*- lexical-binding: t; -*-
;;; Commentary:
;;; Active window visual indicators for Doom Emacs.
;;; This module provides clear visual feedback for the active window,
;;; including: dimmed inactive buffers, high-contrast mode-line,
;;; blinking cursor in active window only, and window divider styling.
;;;
;;; It wraps the generic `focus-window' package with Doom-specific
;;; configuration (theme detection, modeline integration, popup awareness).
;;;
;;; Usage: Add (+focus-window) to your init.el under :ui

(defconst +focus-window-version "1.0.0"
  "Current version of the focus-window module.")

;; Feature flags that can be customized per-user
(defvar +focus-window-dimmer t
  "If non-nil, dim inactive buffers using `dimmer'.")

(defvar +focus-window-mode-line t
  "If non-nil, use high-contrast mode-line for active window.")

(defvar +focus-window-cursor t
  "If non-nil, use blinking cursor only in active window.")

(defvar +focus-window-dividers t
  "If non-nil, enable window dividers with custom styling.")

(defvar +focus-window-vterm t
  "If non-nil, enable mode-line in vterm buffers.")

(provide 'init)