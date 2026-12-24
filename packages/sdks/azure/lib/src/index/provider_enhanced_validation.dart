// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderEnhancedValidation({
  /// Should the AzureRM Provider validate location arguments against the list of supported Azure Locations?
  final pulumi.Input<bool?>? locations,

  /// Should the AzureRM Provider validate Resource Provider arguments against the list of supported Resource Providers? When enabled, invalid resource providers are caught at plan time; when disabled, they are caught at apply time.
  final pulumi.Input<bool?>? resourceProviders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'resourceProviders': ?resourceProviders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        pulumi.decodeBool,
      ),
      resourceProviders: pulumi.decodeOptionalInput(
        map['resourceProviders'],
        pulumi.decodeBool,
      ),
    );
  }
}
