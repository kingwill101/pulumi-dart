// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget_config_ui_settings_data_store_ui_config.dart';
import 'widget_config_ui_settings_generative_answer_config.dart';
import 'widget_config_ui_settings_search_addon_spec.dart';

class const WidgetConfigUiSettings({
  /// Per data store configuration.
  /// Structure is documented below.
  final pulumi.Input<List<WidgetConfigUiSettingsDataStoreUiConfig>?>?
  dataStoreUiConfigs,

  /// The default ordering for search results if specified.
  /// Used to set SearchRequest#orderBy on applicable requests.
  final pulumi.Input<String?>? defaultSearchRequestOrderBy,

  /// If set to true, the widget will not collect user events.
  final pulumi.Input<bool?>? disableUserEventsCollection,

  /// Whether or not to enable autocomplete.
  final pulumi.Input<bool?>? enableAutocomplete,

  /// If set to true, the widget will enable the create agent button.
  final pulumi.Input<bool?>? enableCreateAgentButton,

  /// If set to true, the widget will enable people search.
  final pulumi.Input<bool?>? enablePeopleSearch,

  /// Turn on or off collecting the search result quality feedback from end users.
  final pulumi.Input<bool?>? enableQualityFeedback,

  /// Whether to enable safe search.
  final pulumi.Input<bool?>? enableSafeSearch,

  /// Whether to enable search-as-you-type behavior for the search widget.
  final pulumi.Input<bool?>? enableSearchAsYouType,

  /// If set to true, the widget will enable visual content summary on applicable
  /// search requests. Only used by healthcare search.
  final pulumi.Input<bool?>? enableVisualContentSummary,

  /// Describes generative answer configuration.
  /// Structure is documented below.
  final pulumi.Input<WidgetConfigUiSettingsGenerativeAnswerConfig?>?
  generativeAnswerConfig,

  /// Describes widget (or web app) interaction type
  /// Possible values are: `SEARCH_ONLY`, `SEARCH_WITH_ANSWER`, `SEARCH_WITH_FOLLOW_UPS`.
  final pulumi.Input<String?>? interactionType,

  /// Controls whether result extract is display and how (snippet or extractive answer).
  /// Default to no result if unspecified.
  /// Possible values are: `SNIPPET`, `EXTRACTIVE_ANSWER`.
  final pulumi.Input<String?>? resultDescriptionType,

  /// SearchAddonSpec is used to disable add-ons for search. By default, if this
  /// field is not specified, add-ons are enabled wherever applicable.
  /// This field is only supported for search requests.
  /// Structure is documented below.
  final pulumi.Input<WidgetConfigUiSettingsSearchAddonSpec?>? searchAddonSpec,

  /// Whether to show the admin-configured display name for data connectors in
  /// the widget sources UI (instead of the connector kind). Opt-in; defaults
  /// to false.
  final pulumi.Input<bool?>? sourceAdminDisplayNameEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreUiConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<WidgetConfigUiSettingsDataStoreUiConfig>,
            List<Map<String, dynamic>>
          >(
            dataStoreUiConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  WidgetConfigUiSettingsDataStoreUiConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultSearchRequestOrderBy': ?defaultSearchRequestOrderBy,
      'disableUserEventsCollection': ?disableUserEventsCollection,
      'enableAutocomplete': ?enableAutocomplete,
      'enableCreateAgentButton': ?enableCreateAgentButton,
      'enablePeopleSearch': ?enablePeopleSearch,
      'enableQualityFeedback': ?enableQualityFeedback,
      'enableSafeSearch': ?enableSafeSearch,
      'enableSearchAsYouType': ?enableSearchAsYouType,
      'enableVisualContentSummary': ?enableVisualContentSummary,
      'generativeAnswerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WidgetConfigUiSettingsGenerativeAnswerConfig,
            Map<String, dynamic>
          >(generativeAnswerConfig, (value) => value.toMap()),
      'interactionType': ?interactionType,
      'resultDescriptionType': ?resultDescriptionType,
      'searchAddonSpec':
          ?pulumi.Input.mapOptionalInputValue<
            WidgetConfigUiSettingsSearchAddonSpec,
            Map<String, dynamic>
          >(searchAddonSpec, (value) => value.toMap()),
      'sourceAdminDisplayNameEnabled': ?sourceAdminDisplayNameEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreUiConfigs: pulumi.decodeOptionalInput(
        map['dataStoreUiConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          WidgetConfigUiSettingsDataStoreUiConfig.fromMap,
        ),
      ),
      defaultSearchRequestOrderBy: pulumi.decodeOptionalInput(
        map['defaultSearchRequestOrderBy'],
        pulumi.decodeString,
      ),
      disableUserEventsCollection: pulumi.decodeOptionalInput(
        map['disableUserEventsCollection'],
        pulumi.decodeBool,
      ),
      enableAutocomplete: pulumi.decodeOptionalInput(
        map['enableAutocomplete'],
        pulumi.decodeBool,
      ),
      enableCreateAgentButton: pulumi.decodeOptionalInput(
        map['enableCreateAgentButton'],
        pulumi.decodeBool,
      ),
      enablePeopleSearch: pulumi.decodeOptionalInput(
        map['enablePeopleSearch'],
        pulumi.decodeBool,
      ),
      enableQualityFeedback: pulumi.decodeOptionalInput(
        map['enableQualityFeedback'],
        pulumi.decodeBool,
      ),
      enableSafeSearch: pulumi.decodeOptionalInput(
        map['enableSafeSearch'],
        pulumi.decodeBool,
      ),
      enableSearchAsYouType: pulumi.decodeOptionalInput(
        map['enableSearchAsYouType'],
        pulumi.decodeBool,
      ),
      enableVisualContentSummary: pulumi.decodeOptionalInput(
        map['enableVisualContentSummary'],
        pulumi.decodeBool,
      ),
      generativeAnswerConfig: pulumi.decodeOptionalObjectInput(
        map['generativeAnswerConfig'],
        WidgetConfigUiSettingsGenerativeAnswerConfig.fromMap,
      ),
      interactionType: pulumi.decodeOptionalInput(
        map['interactionType'],
        pulumi.decodeString,
      ),
      resultDescriptionType: pulumi.decodeOptionalInput(
        map['resultDescriptionType'],
        pulumi.decodeString,
      ),
      searchAddonSpec: pulumi.decodeOptionalObjectInput(
        map['searchAddonSpec'],
        WidgetConfigUiSettingsSearchAddonSpec.fromMap,
      ),
      sourceAdminDisplayNameEnabled: pulumi.decodeOptionalInput(
        map['sourceAdminDisplayNameEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
