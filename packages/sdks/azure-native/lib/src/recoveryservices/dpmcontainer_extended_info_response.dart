// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information of the DPMContainer.
class const DPMContainerExtendedInfoResponse({
  /// Last refresh time of the DPMContainer.
  final pulumi.Input<String?>? lastRefreshedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lastRefreshedAt': ?lastRefreshedAt};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastRefreshedAt: pulumi.decodeOptionalInput(
        map['lastRefreshedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
