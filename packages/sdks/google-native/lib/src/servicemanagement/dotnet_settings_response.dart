// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'common_language_settings_response.dart';

/// Settings for Dotnet client libraries.
class const DotnetSettingsResponse({
  /// Some settings.
  required final pulumi.Input<CommonLanguageSettingsResponse> common,

  /// Namespaces which must be aliased in snippets due to a known (but non-generator-predictable) naming collision
  required final pulumi.Input<List<String>> forcedNamespaceAliases,

  /// Method signatures (in the form "service.method(signature)") which are provided separately, so shouldn't be generated. Snippets *calling* these methods are still generated, however.
  required final pulumi.Input<List<String>> handwrittenSignatures,

  /// List of full resource types to ignore during generation. This is typically used for API-specific Location resources, which should be handled by the generator as if they were actually the common Location resources. Example entry: "documentai.googleapis.com/Location"
  required final pulumi.Input<List<String>> ignoredResources,

  /// Map from full resource types to the effective short name for the resource. This is used when otherwise resource named from different services would cause naming collisions. Example entry: "datalabeling.googleapis.com/Dataset": "DataLabelingDataset"
  required final pulumi.Input<Map<String, String>> renamedResources,

  /// Map from original service names to renamed versions. This is used when the default generated types would cause a naming conflict. (Neither name is fully-qualified.) Example: Subscriber to SubscriberServiceApi.
  required final pulumi.Input<Map<String, String>> renamedServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'common':
          pulumi.Input.mapInputValue<
            CommonLanguageSettingsResponse,
            Map<String, dynamic>
          >(common, (value) => value.toMap()),
      'forcedNamespaceAliases': forcedNamespaceAliases,
      'handwrittenSignatures': handwrittenSignatures,
      'ignoredResources': ignoredResources,
      'renamedResources': renamedResources,
      'renamedServices': renamedServices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      common: pulumi.decodeObjectInput(
        map['common'],
        CommonLanguageSettingsResponse.fromMap,
      ),
      forcedNamespaceAliases: pulumi.decodeInput(
        map['forcedNamespaceAliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      handwrittenSignatures: pulumi.decodeInput(
        map['handwrittenSignatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ignoredResources: pulumi.decodeInput(
        map['ignoredResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      renamedResources: pulumi.decodeInput(
        map['renamedResources'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      renamedServices: pulumi.decodeInput(
        map['renamedServices'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
