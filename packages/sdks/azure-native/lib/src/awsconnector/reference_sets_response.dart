// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipset_reference_response.dart';

/// Definition of ReferenceSets
class const ReferenceSetsResponse({
  /// Property ipSetReferences
  final pulumi.Input<Map<String, IPSetReferenceResponse>?>? ipSetReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSetReferences':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, IPSetReferenceResponse>,
            Map<String, Map<String, dynamic>>
          >(
            ipSetReferences,
            (value) =>
                pulumi.Input.encodeMapValues<
                  IPSetReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSetReferences: pulumi.decodeOptionalInput(
        map['ipSetReferences'],
        (value) =>
            pulumi.decodeObjectMap(value, IPSetReferenceResponse.fromMap),
      ),
    );
  }
}
