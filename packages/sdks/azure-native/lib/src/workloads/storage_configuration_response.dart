// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the storage configuration.
class const StorageConfigurationResponse({
  /// The properties of the transport directory attached to the VIS. The default for transportFileShareConfiguration is the createAndMount flow if storage configuration is missing.
  final pulumi.Input<dynamic>? transportFileShareConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transportFileShareConfiguration': ?transportFileShareConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transportFileShareConfiguration: pulumi.decodeOptionalInput(
        map['transportFileShareConfiguration'],
        (value) => value,
      ),
    );
  }
}
