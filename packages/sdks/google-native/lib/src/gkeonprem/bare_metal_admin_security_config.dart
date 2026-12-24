// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization.dart';

/// Specifies the security related settings for the bare metal admin cluster.
class const BareMetalAdminSecurityConfig({
  /// Configures user access to the admin cluster.
  final pulumi.Input<Authorization?>? authorization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            Authorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        Authorization.fromMap,
      ),
    );
  }
}
