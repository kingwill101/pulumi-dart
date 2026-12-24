// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDestroyShutdown({
  /// Experimental: seconds to wait for guest shutdown before failing destroy. Defaults to 30.
  final pulumi.Input<double?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timeout': ?timeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeNumber),
    );
  }
}
