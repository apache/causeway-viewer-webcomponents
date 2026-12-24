# Viewer change history

Use these links in a standalone checkout to open the original proposals.
Each directory contains the complete archived record, including any experiments and supporting files.
The [source snapshot](https://github.com/apache/causeway/tree/f1ebab1e02c5fea0dab6c8e031f59d61ef693366/openspec/changes/archive) is the reference for old commands and paths that assumed a full Causeway checkout.
The [capability index](ownership.md) maps the live specifications.

The first group moved here.
The second group consists of historical copies shared with Causeway because the viewer, provider and Reference Application work was recorded together.
Consult the current owner for live requirements.
The [framework build baseline](https://github.com/apache/causeway/blob/f1ebab1e02c5fea0dab6c8e031f59d61ef693366/openspec/changes/archive/2026-12-21-restore-webcomponents-build-health/proposal.md) stays in Causeway.

## Reproducing the import

The [path list](archive-paths.txt) selects 91 archives, 91 preceding active paths and 12 retired draft paths.
Four still-present drafts were excluded to avoid importing unrelated live state.
Filtering the source at `f1ebab1e02c5fea0dab6c8e031f59d61ef693366` produced `0bf76f22c7b45f78f9705e45d348cc513eb66a0e`.
The filtered commits were replayed on the viewer branch after `433096c2ca4a1b1969d0fb6432eb0c873f08d3e9`.
The [commit map](archive-commits.txt) pairs each of the 294 original Causeway revisions with its rebased viewer revision.
Author identities and timestamps matched for every pair.
The 838 files in the [archive trees](archive-trees.txt) preserve original content and modes, including existing whitespace in nine generated evidence files.
Run the following from the viewer root with a complete clone to check the imported directories.

```bash
set -e
while read -r tree change; do
    test "$(git rev-parse "HEAD:openspec/changes/archive/$change")" = "$tree"
done < migration/archive-trees.txt
git merge-base --is-ancestor 8506cbedf43497bc90149f7d445320d7c88657d0 HEAD
```

## Viewer-only changes

| Change | Viewer deltas | Other historical deltas |
|---|---|---|
| [2026-08-15-establish-graphql-web-component-foundation](../openspec/changes/archive/2026-08-15-establish-graphql-web-component-foundation/proposal.md) | graphql-web-component-context | — |
| [2026-08-16-add-domain-web-component-interactions](../openspec/changes/archive/2026-08-16-add-domain-web-component-interactions/proposal.md) | domain-web-components | — |
| [2026-08-16-add-read-only-domain-web-components](../openspec/changes/archive/2026-08-16-add-read-only-domain-web-components/proposal.md) | domain-web-components | — |
| [2026-08-18-add-composite-object-web-component](../openspec/changes/archive/2026-08-18-add-composite-object-web-component/proposal.md) | domain-web-components | — |
| [2026-08-18-add-menubar-web-components](../openspec/changes/archive/2026-08-18-add-menubar-web-components/proposal.md) | domain-web-components | — |
| [2026-08-19-add-generic-htmx-web-component-viewer](../openspec/changes/archive/2026-08-19-add-generic-htmx-web-component-viewer/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-08-20-fix-menu-dismissal](../openspec/changes/archive/2026-08-20-fix-menu-dismissal/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-08-20-refine-web-component-interaction-presentation](../openspec/changes/archive/2026-08-20-refine-web-component-interaction-presentation/proposal.md) | domain-web-components | — |
| [2026-08-21-analyze-web-component-theming-kit](../openspec/changes/archive/2026-08-21-analyze-web-component-theming-kit/proposal.md) | web-component-theming-kit-analysis | — |
| [2026-08-21-evaluate-vaadin-web-components-for-graphql-viewer](../openspec/changes/archive/2026-08-21-evaluate-vaadin-web-components-for-graphql-viewer/proposal.md) | vaadin-web-component-graphql-viewer-evaluation | — |
| [2026-08-22-add-vaadin-reference-widget-pilot](../openspec/changes/archive/2026-08-22-add-vaadin-reference-widget-pilot/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-reference-widget-pilot | — |
| [2026-08-24-fix-webcomponent-action-dispatch-correctness](../openspec/changes/archive/2026-08-24-fix-webcomponent-action-dispatch-correctness/proposal.md) | domain-web-components | — |
| [2026-08-25-add-declarative-associated-action-composition](../openspec/changes/archive/2026-08-25-add-declarative-associated-action-composition/proposal.md) | domain-web-components | — |
| [2026-08-25-add-html-authored-htmx-pages](../openspec/changes/archive/2026-08-25-add-html-authored-htmx-pages/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-08-25-fix-petclinic-logo-navigation](../openspec/changes/archive/2026-08-25-fix-petclinic-logo-navigation/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-08-26-defer-action-prompt-validation-until-focus-leave](../openspec/changes/archive/2026-08-26-defer-action-prompt-validation-until-focus-leave/proposal.md) | domain-web-components | — |
| [2026-08-26-fix-field-widget-keyboard-focus](../openspec/changes/archive/2026-08-26-fix-field-widget-keyboard-focus/proposal.md) | domain-web-components, vaadin-semantic-editor-families | — |
| [2026-08-26-fix-menubar-focus-leave-dismissal](../openspec/changes/archive/2026-08-26-fix-menubar-focus-leave-dismissal/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-08-26-improve-multiline-property-layout](../openspec/changes/archive/2026-08-26-improve-multiline-property-layout/proposal.md) | domain-web-components | — |
| [2026-08-26-preserve-field-clear-focus](../openspec/changes/archive/2026-08-26-preserve-field-clear-focus/proposal.md) | domain-web-components, vaadin-semantic-editor-families | — |
| [2026-08-27-fix-deleted-void-action-navigation](../openspec/changes/archive/2026-08-27-fix-deleted-void-action-navigation/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-08-28-add-local-secman-authentication-to-htmx-viewer](../openspec/changes/archive/2026-08-28-add-local-secman-authentication-to-htmx-viewer/proposal.md) | htmx-viewer-local-secman-authentication | — |
| [2026-08-28-refine-property-description-and-value-alignment](../openspec/changes/archive/2026-08-28-refine-property-description-and-value-alignment/proposal.md) | domain-web-components | — |
| [2026-08-28-remove-property-editing-label](../openspec/changes/archive/2026-08-28-remove-property-editing-label/proposal.md) | domain-web-components | — |
| [2026-08-28-replace-property-edit-button-with-icon](../openspec/changes/archive/2026-08-28-replace-property-edit-button-with-icon/proposal.md) | domain-web-components | — |
| [2026-08-28-replace-property-editor-actions-with-icons](../openspec/changes/archive/2026-08-28-replace-property-editor-actions-with-icons/proposal.md) | domain-web-components | — |
| [2026-08-28-replace-web-component-member-attribute-with-id](../openspec/changes/archive/2026-08-28-replace-web-component-member-attribute-with-id/proposal.md) | domain-web-components | — |
| [2026-08-28-shorten-web-component-element-prefix](../openspec/changes/archive/2026-08-28-shorten-web-component-element-prefix/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, graphql-web-component-context, vaadin-web-component-graphql-viewer-evaluation, web-component-theming-kit-analysis | — |
| [2026-08-29-add-description-tooltip-presentation](../openspec/changes/archive/2026-08-29-add-description-tooltip-presentation/proposal.md) | domain-web-components | — |
| [2026-08-29-enhance-collection-headings](../openspec/changes/archive/2026-08-29-enhance-collection-headings/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, graphql-web-component-context | — |
| [2026-08-29-fix-narrow-multiline-property-layout](../openspec/changes/archive/2026-08-29-fix-narrow-multiline-property-layout/proposal.md) | domain-web-components | — |
| [2026-08-29-property-presentation-overrides](../openspec/changes/archive/2026-08-29-property-presentation-overrides/proposal.md) | domain-web-components | — |
| [2026-08-29-reload-htmx-resource-pages](../openspec/changes/archive/2026-08-29-reload-htmx-resource-pages/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-08-29-remove-field-double-borders](../openspec/changes/archive/2026-08-29-remove-field-double-borders/proposal.md) | vaadin-semantic-presentation-adapters | — |
| [2026-08-30-add-action-parameter-component](../openspec/changes/archive/2026-08-30-add-action-parameter-component/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | — |
| [2026-08-30-add-collection-grid-controls-and-paging](../openspec/changes/archive/2026-08-30-add-collection-grid-controls-and-paging/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-collection-grid-adapter | — |
| [2026-08-30-hide-root-only-breadcrumbs](../openspec/changes/archive/2026-08-30-hide-root-only-breadcrumbs/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | — |
| [2026-08-30-improve-action-button-layout](../openspec/changes/archive/2026-08-30-improve-action-button-layout/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | — |
| [2026-08-30-improve-tooltip-contrast](../openspec/changes/archive/2026-08-30-improve-tooltip-contrast/proposal.md) | domain-web-components | — |
| [2026-08-30-localize-date-editor-accessibility](../openspec/changes/archive/2026-08-30-localize-date-editor-accessibility/proposal.md) | domain-web-components, vaadin-semantic-editor-families | — |
| [2026-08-31-fix-modal-prompt-escape-dismissal](../openspec/changes/archive/2026-08-31-fix-modal-prompt-escape-dismissal/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | — |
| [2026-08-31-fix-time-picker-multiline-and-collection-pagination](../openspec/changes/archive/2026-08-31-fix-time-picker-multiline-and-collection-pagination/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-collection-grid-adapter, vaadin-semantic-editor-families | — |
| [2026-08-31-improve-collection-sizing-and-action-placement](../openspec/changes/archive/2026-08-31-improve-collection-sizing-and-action-placement/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-collection-grid-adapter | — |
| [2026-08-31-improve-time-and-multiline-editor-usability](../openspec/changes/archive/2026-08-31-improve-time-and-multiline-editor-usability/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-semantic-editor-families | — |
| [2026-09-01-add-parameter-temporal-range-constraints](../openspec/changes/archive/2026-09-01-add-parameter-temporal-range-constraints/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-semantic-editor-families | — |
| [2026-09-01-add-property-temporal-range-constraints](../openspec/changes/archive/2026-09-01-add-property-temporal-range-constraints/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-semantic-editor-families | — |
| [2026-09-01-add-standalone-collection-component](../openspec/changes/archive/2026-09-01-add-standalone-collection-component/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-collection-grid-adapter | — |
| [2026-09-01-integrate-collection-actions-into-heading](../openspec/changes/archive/2026-09-01-integrate-collection-actions-into-heading/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | — |
| [2026-09-02-add-action-result-presentation-styles](../openspec/changes/archive/2026-09-02-add-action-result-presentation-styles/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | — |
| [2026-09-02-add-collection-row-peek](../openspec/changes/archive/2026-09-02-add-collection-row-peek/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-collection-grid-adapter | — |
| [2026-09-02-extend-petclinic-demo-data](../openspec/changes/archive/2026-09-02-extend-petclinic-demo-data/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-09-03-add-application-authored-htmx-shell](../openspec/changes/archive/2026-09-03-add-application-authored-htmx-shell/proposal.md) | generic-htmx-web-component-viewer | — |
| [2026-09-03-add-generic-vue-web-component-viewer](../openspec/changes/archive/2026-09-03-add-generic-vue-web-component-viewer/proposal.md) | generic-vue-web-component-viewer | — |
| [2026-09-03-add-secured-vue-petclinic-variant](../openspec/changes/archive/2026-09-03-add-secured-vue-petclinic-variant/proposal.md) | generic-vue-web-component-viewer, htmx-viewer-local-secman-authentication, vue-viewer-local-secman-authentication, web-component-secman-spring-authentication-bridge | — |
| [2026-09-03-declaratively-author-viewer-context-boundaries](../openspec/changes/archive/2026-09-03-declaratively-author-viewer-context-boundaries/proposal.md) | generic-htmx-web-component-viewer, graphql-web-component-context | — |
| [2026-09-03-place-secured-sign-out-in-tertiary-menu](../openspec/changes/archive/2026-09-03-place-secured-sign-out-in-tertiary-menu/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, generic-vue-web-component-viewer, htmx-viewer-local-secman-authentication, vue-viewer-local-secman-authentication | — |
| [2026-09-03-reconcile-vue-petclinic-with-htmx](../openspec/changes/archive/2026-09-03-reconcile-vue-petclinic-with-htmx/proposal.md) | generic-vue-web-component-viewer | — |
| [2026-09-03-support-web-component-logout-and-local-redirects](../openspec/changes/archive/2026-09-03-support-web-component-logout-and-local-redirects/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, generic-vue-web-component-viewer | — |
| [2026-09-04-add-pdf-document-reader](../openspec/changes/archive/2026-09-04-add-pdf-document-reader/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, pdfjs-property-document-reader | — |
| [2026-09-04-enlarge-preview-toggle-icon](../openspec/changes/archive/2026-09-04-enlarge-preview-toggle-icon/proposal.md) | domain-web-components | — |
| [2026-09-04-fix-account-menu-and-vue-action-results](../openspec/changes/archive/2026-09-04-fix-account-menu-and-vue-action-results/proposal.md) | generic-htmx-web-component-viewer, generic-vue-web-component-viewer, htmx-viewer-local-secman-authentication, vue-viewer-local-secman-authentication | — |
| [2026-09-04-fix-vaadin-preview-toggle-icon-parity](../openspec/changes/archive/2026-09-04-fix-vaadin-preview-toggle-icon-parity/proposal.md) | vaadin-collection-grid-adapter | — |
| [2026-09-04-refine-pdf-reader-navigation-and-petclinic-agreement](../openspec/changes/archive/2026-09-04-refine-pdf-reader-navigation-and-petclinic-agreement/proposal.md) | generic-htmx-web-component-viewer, generic-vue-web-component-viewer, pdfjs-property-document-reader | — |
| [2026-09-04-remove-preview-fragment-titles](../openspec/changes/archive/2026-09-04-remove-preview-fragment-titles/proposal.md) | generic-htmx-web-component-viewer, generic-vue-web-component-viewer | — |
| [2026-09-04-rename-peek-web-component-to-preview](../openspec/changes/archive/2026-09-04-rename-peek-web-component-to-preview/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | — |
| [2026-09-04-restore-secured-tertiary-menu-actions](../openspec/changes/archive/2026-09-04-restore-secured-tertiary-menu-actions/proposal.md) | htmx-viewer-local-secman-authentication, vue-viewer-local-secman-authentication | — |
| [2026-09-05-add-declarative-layout-components](../openspec/changes/archive/2026-09-05-add-declarative-layout-components/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, generic-vue-web-component-viewer, graphql-web-component-context | — |
| [2026-09-06-add-unreferenced-member-components](../openspec/changes/archive/2026-09-06-add-unreferenced-member-components/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, generic-vue-web-component-viewer | — |
| [2026-09-06-refine-declarative-layout-ui](../openspec/changes/archive/2026-09-06-refine-declarative-layout-ui/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, generic-vue-web-component-viewer | — |
| [2026-09-06-simplify-petowner-declarative-layout](../openspec/changes/archive/2026-09-06-simplify-petowner-declarative-layout/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, generic-vue-web-component-viewer | — |
| [2026-09-07-compact-unreferenced-action-presentation](../openspec/changes/archive/2026-09-07-compact-unreferenced-action-presentation/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, generic-vue-web-component-viewer | — |
| [2026-09-27-document-webcomponent-viewers](../openspec/changes/archive/2026-09-27-document-webcomponent-viewers/proposal.md) | webcomponent-viewer-documentation | — |

## Shared changes

| Change | Viewer deltas | Other historical deltas |
|---|---|---|
| [2026-08-23-add-referenceapp-webcomponent-regression-suite](../openspec/changes/archive/2026-08-23-add-referenceapp-webcomponent-regression-suite/proposal.md) | generic-htmx-web-component-viewer | reference-application-viewer-regression-suite |
| [2026-08-23-harden-webcomponent-input-value-semantics](../openspec/changes/archive/2026-08-23-harden-webcomponent-input-value-semantics/proposal.md) | domain-web-components | rich-graphql-value-semantics |
| [2026-08-24-add-paged-graphql-reference-autocomplete](../openspec/changes/archive/2026-08-24-add-paged-graphql-reference-autocomplete/proposal.md) | domain-web-components, vaadin-reference-widget-pilot | reference-application-viewer-regression-suite, rich-graphql-reference-autocomplete-windowing |
| [2026-08-24-fix-webcomponent-opaque-route-correctness](../openspec/changes/archive/2026-08-24-fix-webcomponent-opaque-route-correctness/proposal.md) | generic-htmx-web-component-viewer | reference-application-viewer-regression-suite |
| [2026-08-24-fix-webcomponent-union-projection-correctness](../openspec/changes/archive/2026-08-24-fix-webcomponent-union-projection-correctness/proposal.md) | domain-web-components | reference-application-viewer-regression-suite, rich-graphql-object-interaction-correctness |
| [2026-08-24-fix-webcomponent-versionless-identity-preparation](../openspec/changes/archive/2026-08-24-fix-webcomponent-versionless-identity-preparation/proposal.md) | domain-web-components | reference-application-viewer-regression-suite |
| [2026-08-25-expand-vaadin-semantic-editor-families](../openspec/changes/archive/2026-08-25-expand-vaadin-semantic-editor-families/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-semantic-editor-families | reference-application-viewer-regression-suite |
| [2026-08-25-make-vaadin-default-for-webcomponent-viewer](../openspec/changes/archive/2026-08-25-make-vaadin-default-for-webcomponent-viewer/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-reference-widget-pilot, vaadin-semantic-editor-families | reference-application-viewer-regression-suite |
| [2026-08-28-extend-vaadin-to-domain-member-presentation](../openspec/changes/archive/2026-08-28-extend-vaadin-to-domain-member-presentation/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-semantic-editor-families, vaadin-semantic-presentation-adapters | reference-application-viewer-regression-suite |
| [2026-08-28-use-vaadin-grid-for-collection-presentation](../openspec/changes/archive/2026-08-28-use-vaadin-grid-for-collection-presentation/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-collection-grid-adapter | reference-application-viewer-regression-suite |
| [2026-08-28-use-vaadin-menu-bar-for-application-menus](../openspec/changes/archive/2026-08-28-use-vaadin-menu-bar-for-application-menus/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-application-menubar-adapter | reference-application-viewer-regression-suite |
| [2026-08-29-add-breadcrumbs-web-component](../openspec/changes/archive/2026-08-29-add-breadcrumbs-web-component/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, graphql-web-component-context | rich-graphql-navigable-breadcrumbs |
| [2026-08-29-use-full-width-sample-pages](../openspec/changes/archive/2026-08-29-use-full-width-sample-pages/proposal.md) | generic-htmx-web-component-viewer | reference-application-viewer-regression-suite |
| [2026-08-30-add-collection-sorting-and-filtering](../openspec/changes/archive/2026-08-30-add-collection-sorting-and-filtering/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, vaadin-collection-grid-adapter | rich-graphql-collection-windowing |
| [2026-08-30-confirm-destructive-actions](../openspec/changes/archive/2026-08-30-confirm-destructive-actions/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | rich-graphql-member-metadata |
| [2026-08-30-enhance-action-presentation](../openspec/changes/archive/2026-08-30-enhance-action-presentation/proposal.md) | domain-web-components, generic-htmx-web-component-viewer, graphql-web-component-context, vaadin-application-menubar-adapter | rich-graphql-member-metadata |
| [2026-08-31-add-domain-object-link-icons](../openspec/changes/archive/2026-08-31-add-domain-object-link-icons/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | rich-graphql-navigable-breadcrumbs |
| [2026-08-31-support-action-prompt-styles](../openspec/changes/archive/2026-08-31-support-action-prompt-styles/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | rich-graphql-member-metadata |
| [2026-09-02-add-declarative-action-result-presentation](../openspec/changes/archive/2026-09-02-add-declarative-action-result-presentation/proposal.md) | domain-web-components, generic-htmx-web-component-viewer | rich-graphql-member-metadata |
