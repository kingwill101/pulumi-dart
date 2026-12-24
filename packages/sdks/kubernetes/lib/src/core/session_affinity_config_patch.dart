// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_ipconfig_patch.dart';

/// SessionAffinityConfig represents the configurations of session affinity.
class const SessionAffinityConfigPatch({
  /// clientIP contains the configurations of Client IP based session affinity.
  final pulumi.Input<ClientIPConfigPatch?>? clientIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIP':
          ?pulumi.Input.mapOptionalInputValue<
            ClientIPConfigPatch,
            Map<String, dynamic>
          >(clientIP, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIP: pulumi.decodeOptionalObjectInput(
        map['clientIP'],
        ClientIPConfigPatch.fromMap,
      ),
    );
  }
}
