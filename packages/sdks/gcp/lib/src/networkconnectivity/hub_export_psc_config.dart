// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HubExportPscConfig({
  /// Whether Private Service Connect endpoints for global Google APIs are propagated. The default value is false.
  final pulumi.Input<bool?>? globalGoogleApis,

  /// Whether Private Service Connect endpoints for published services (regional ILBs) and regional Google APIs are propagated.
  final pulumi.Input<bool?>? publishedServicesAndRegionalGoogleApis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalGoogleApis': ?globalGoogleApis,
      'publishedServicesAndRegionalGoogleApis':
          ?publishedServicesAndRegionalGoogleApis,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalGoogleApis: pulumi.decodeOptionalInput(
        map['globalGoogleApis'],
        pulumi.decodeBool,
      ),
      publishedServicesAndRegionalGoogleApis: pulumi.decodeOptionalInput(
        map['publishedServicesAndRegionalGoogleApis'],
        pulumi.decodeBool,
      ),
    );
  }
}
