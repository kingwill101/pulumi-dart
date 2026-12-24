import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of IPSetReference
class const IPSetReferenceResponse({
  /// A resource ARN.
  final pulumi.Input<String?>? referenceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceArn': ?referenceArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceArn: pulumi.decodeOptionalInput(
        map['referenceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
