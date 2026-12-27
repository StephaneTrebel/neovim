# Configuration Neovim — pistes à suivre

Audit du 27 décembre 2026, sur Neovim 0.12.2. « Usage détecté » décrit la configuration et les tests, pas la fréquence d’utilisation.

## Appliqué dans le worktree

| Plugin actuel | Usage détecté | Changement appliqué |
| --- | --- | --- |
| Telescope + `telescope-fzf-native.nvim` | `Espace f` appelait une commande absente. | `Espace f` : fichiers, `Espace /` : recherche de contenu, `Espace Espace` : buffers. `make` et un compilateur activent le tri natif à l’installation ou à la mise à jour ; sans bibliothèque, le tri standard fonctionne. `fzf` reste disponible en CLI, indépendamment de Neovim. |
| EditorConfig et commentaires natifs | Les anciens plugins faisaient doublon. | `editorconfig-vim` et `NERDCommenter` retirés ; `.editorconfig`, `gc` et `gcc` restent disponibles. |
| NERDTree + `nerdtree-buffer-ops` | Arbre peu utilisé depuis le passage à la navigation par buffers. | Retirés, raccourcis compris. Pas de nouveau navigateur. |
| Fork communautaire Obsidian (`obsidian-community.nvim`) | Quatre espaces, notes quotidiennes, suivi de liens. | Fork testé sur un coffre factice, mêmes espaces et daily notes, Telescope comme picker. Utiliser `:Obsidian today`, `:Obsidian quick_switch`, etc. La complétion de liens utilise le LSP natif du fork dans les coffres ; `Ctrl-y` accepte la suggestion native. |
| Conform à la place de Neoformat | Formateurs et replis en doublon avec CoC. | `Espace b` (buffer ou sélection) et `:Format`. Prettier du projet en priorité pour JS/JSX, TS/TSX, JSON, HTML, CSS/SCSS et YAML ; `lua-format` pour Lua ; `rustfmt` selon Cargo pour Rust. Pas de C++, Terraform, Python, SVG, JSONC ni de repli global ou LSP ; pas de formatage automatique ajouté. CoC reste en place hors formatage manuel et `formatexpr` TS/JSON. |
| Go | Ancienne couche `vim-go`, `gopls` et `GoFmt`. | Configuration retirée ; détection et syntaxe natives conservées. |
| `coc-rust-analyzer` | Navigation, diagnostics et actions Rust via CoC. | `rustaceanvim` retiré pour ne pas lancer deux serveurs. Clippy, `Espace e` et le formatage par Conform sont conservés. |

## Priorité 1 — réparer ce qui gêne déjà

| Plugin actuel | Usage détecté | Changement possible |
| --- | --- | --- |
| CoC / mappings natifs | Le leader est maintenant défini en premier. `gi` est toujours défini deux fois ; le raccourci Rust remplace partout `Espace e`. | **Correction ultérieure :** éliminer ces collisions. Réévaluer la validation de la complétion par Entrée seulement si elle déclenche des insertions involontaires. |
| [Module Git](nvim/lua/modules/git/README.adoc) | Sur un conflit sans section `|||||||`, `KeepLeft` et `KeepBoth` modifient le buffer avant d’échouer. | **Remplacement natif :** tester `:diffget LOCAL` / `:diffget REMOTE` dans le buffer fusionné, puis retirer le script si ce flux suffit. |
| [Éditeur](nvim/lua/modules/editor/README.adoc) et [apparence](nvim/lua/modules/appearance/README.adoc) | `cmdheight` et `modelines` écrits dans `vim.g` sans effet ; sauvegardes configurées dans deux modules. | **Correction :** utiliser les options Neovim et un seul endroit pour swap, backups et undo. |
| `vim.pack` / anciens `plug.vim` | Gestionnaire natif actif, documenté dans [le README actuel](nvim/README.adoc) ; ancien répertoire `plugged` inutilisé par la configuration auditée. | **Supprimer** les anciens chargeurs puis inventorier les répertoires locaux avant de les effacer. Si CoC doit suivre `release`, la clé `vim.pack` est `version`, pas `branch`. |

## Priorité 2 — faire de la place sans changer les usages

| Plugin actuel | Usage détecté | Changement possible |
| --- | --- | --- |
| `VisIncr` | Incréments en bloc ; aucune config dédiée détectée. | **Remplacement natif** pour les seules séries numériques : `g<C-a>` / `g<C-x>` en sélection. Garder si les séries de dates sont utiles. |
| `vim-vsnip`, ancien `nvim-cmp` | `vim-vsnip` est inactif mais verrouillé ; `lua/vim_cmp.lua` est hors du registre. L'ancien fichier Hardtime ne contenait que `termguicolors` d'actif : ce réglage est passé au module d'apparence. | **Suppression** des restes inactifs lors d'un lot dédié. |
| `vimproc.vim`, `vim-indent-guides` | Pas d’appel explicite à `vimproc` dans la config ; les guides ne sont pas activés par défaut. | **Suppression à l’essai**, un à la fois. Ne remplacer les guides que si leur absence gêne. |
| `typescript-vim`, `vim-javascript`, `jsdoc-syntax.vim` | Coloration historique JS/TS et JSDoc. | **Suppression à l’essai** sur un projet TS/Vue ; tester les syntaxes natives, puis Tree-sitter seulement là où il apporte quelque chose. |
| `vim-expand-region` | Sélection progressive ; CoC configure aussi une sélection par plage LSP. | **Suppression conditionnelle** si la sélection LSP suffit ; sinon garder la fonction pour les buffers sans serveur. |
| `vim-autoswap` | Détection tmux activée pour rejoindre l’instance qui édite déjà le fichier. | **Conserver** si ce scénario est fréquent ; sinon essayer le comportement swap natif avant suppression. |
| `vim-airline` | Barre active ; le réglage manuel de `statusline` pour CoC n’est pas le réglage effectif. | **Correction :** choisir l’intégration Airline ou une petite `statusline` native, pas les deux. |
| `smear-cursor.nvim` | Animation visuelle activée globalement. | **Conserver** si souhaitée ; **supprimer** si elle distrait ou gêne le rendu dans un terminal distant. |
| `vim-fugitive`, `vim-surround`, `vim-abolish`, `gruvbox.nvim`, `emmet-vim` | Git, édition des délimiteurs, substitutions, thème et expansion HTML ; fréquence non mesurée. | **Conserver** ceux qui servent. Tester le retrait d’Emmet seulement si ses expansions ne sont pas utilisées, sans remplacer un plugin juste pour passer en Lua. |

## À décider après essai sur les vrais usages

| Plugin actuel | Usage détecté | Changement possible |
| --- | --- | --- |
| `coc-tsserver`, `coc-volar`, `coc-json`, `coc-ltex`, `coc-python`, `coc-pairs`, `coc-emoji` | Extensions détectées sur la machine ; seulement certaines sont configurées dans le dépôt. LTeX est configuré en français pour Markdown/AsciiDoc. | **Conserver** TS/Vue et LTeX jusqu’à validation de leur remplacement. Vérifier l’usage de Python, des paires et des emojis avant de retirer quoi que ce soit. Tester la complétion native avant d’ajouter un autre moteur si CoC est remplacé. |
| Plugin local WESL + CoC | Détection WESL et parser local ; `wgsl-analyzer` sous racine `wesl.toml`. | **Conserver** ; documenter l’installation du parser et la condition de racine. |
| EasyMotion | `s` déclenche le saut à deux caractères et remplace la commande native. | **Conserver** si le geste est acquis ; sinon récupérer `s`. [Flash](https://github.com/folke/flash.nvim) n’est utile que si la navigation étiquetée te manque. |
| `plenary.nvim` | Encore nécessaire à Telescope ; le fork Obsidian n’en dépend pas. | **Conserver** tant que Telescope en a besoin. |
| `markdown-preview.nvim` | Aperçu navigateur activable en Markdown ; binaire local présent. | **Conserver** si l’aperçu navigateur sert. Sinon **supprimer**, ou essayer un rendu dans Neovim si c’est le besoin réel. |

## À l’intégration, puis purge locale à la fin

Pour le changement Rust, après intégration, désinstaller le paquet devenu inactif avec `:lua vim.pack.del({ 'rustaceanvim' })`. Ne pas retirer `coc-rust-analyzer`.

- Sur un profil qui possède déjà Telescope, lancer `:lua vim.pack.update({ 'telescope.nvim' })` et valider la mise à jour, puis redémarrer : Neovim 0.12.2 n’aligne pas automatiquement le checkout installé sur la révision du lockfile. La révision testée contient le [correctif du previewer](https://github.com/nvim-telescope/telescope.nvim/commit/1e1bab730218eaf97fce743be3f56e51075928ac).
- Lors de la purge finale, supprimer avec `vim.pack.del` les copies devenues inactives encore présentes : `vim-go`, `editorconfig-vim`, `nerdcommenter`, `nerdtree`, `nerdtree-buffer-ops`, `neoformat`, `obsidian.nvim` (l’ancien ; ne pas supprimer `obsidian-community.nvim`). Neovim peut recréer les entrées du verrou tant que les répertoires sont sur disque.
- Exécuter `:CocUninstall coc-go`, puis vérifier avec `:CocList extensions`. Pas besoin de désinstaller les outils Go du système ni d’effacer les caches.

Sur un profil vierge, le verrou actuel de CoC ne fournit pas `build/index.js`. Ce problème préexiste à cette migration : le serveur CoC a démarré avec la copie de l’installation existante, mais pas avec le paquet fraîchement téléchargé. La configuration d’installation de CoC n’a pas été modifiée.
