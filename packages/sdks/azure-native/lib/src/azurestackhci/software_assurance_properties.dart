// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Software Assurance properties of the cluster.
class const SoftwareAssuranceProperties({
  /// Customer Intent for Software Assurance Benefit.
  final pulumi.Input<dynamic>? softwareAssuranceIntent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'softwareAssuranceIntent': ?softwareAssuranceIntent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      softwareAssuranceIntent: pulumi.decodeOptionalInput(
        map['softwareAssuranceIntent'],
        (value) => value,
      ),
    );
  }
}
