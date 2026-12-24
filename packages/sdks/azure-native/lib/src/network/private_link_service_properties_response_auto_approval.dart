// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The auto-approval list of the private link service.
class const PrivateLinkServicePropertiesResponseAutoApproval({
  /// The list of subscriptions.
  final pulumi.Input<List<String>?>? subscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subscriptions': ?subscriptions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
