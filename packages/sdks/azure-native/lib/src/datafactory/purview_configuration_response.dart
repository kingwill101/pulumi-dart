// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Purview configuration.
class const PurviewConfigurationResponse({
  /// Purview resource id.
  final pulumi.Input<String?>? purviewResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'purviewResourceId': ?purviewResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      purviewResourceId: pulumi.decodeOptionalInput(
        map['purviewResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
