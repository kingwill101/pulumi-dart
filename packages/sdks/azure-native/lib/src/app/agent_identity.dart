// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent identity configuration
class const AgentIdentity({
  /// Initial sponsor group ID (required for agent identity)
  required final pulumi.Input<String> initialSponsorGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'initialSponsorGroupId': initialSponsorGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialSponsorGroupId: pulumi.decodeInput(
        map['initialSponsorGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
