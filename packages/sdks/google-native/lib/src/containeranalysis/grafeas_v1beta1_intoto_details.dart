// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1beta1_intoto_signature.dart';
import 'link.dart';

/// This corresponds to a signed in-toto link - it is made up of one or more signatures and the in-toto link itself. This is used for occurrences of a Grafeas in-toto note.
class const GrafeasV1beta1IntotoDetails({
  final pulumi.Input<List<GrafeasV1beta1IntotoSignature>?>? signatures,
  final pulumi.Input<Link?>? signed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrafeasV1beta1IntotoSignature>,
            List<Map<String, dynamic>>
          >(
            signatures,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1beta1IntotoSignature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'signed': ?pulumi.Input.mapOptionalInputValue<Link, Map<String, dynamic>>(
        signed,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signatures: pulumi.decodeOptionalInput(
        map['signatures'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1beta1IntotoSignature.fromMap,
        ),
      ),
      signed: pulumi.decodeOptionalObjectInput(map['signed'], Link.fromMap),
    );
  }
}
