// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Management RP details.
class const ResourceProviderDetailsResponse({
  /// Resource provider namespace.
  required final pulumi.Input<String> resourceProviderNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceProviderNamespace': resourceProviderNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceProviderNamespace: pulumi.decodeInput(
        map['resourceProviderNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
