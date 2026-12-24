// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ClientIPConfig represents the configurations of Client IP based session affinity.
class const ClientIPConfigPatch({
  /// timeoutSeconds specifies the seconds of ClientIP type session sticky time. The value must be &gt;0 && &lt;=86400(for 1 day) if ServiceAffinity == "ClientIP". Default value is 10800(for 3 hours).
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timeoutSeconds': ?timeoutSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
