// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipset_reference.dart';

/// Definition of ReferenceSets
class const ReferenceSets({
  /// Property ipSetReferences
  final pulumi.Input<Map<String, IPSetReference>?>? ipSetReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSetReferences':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, IPSetReference>,
            Map<String, Map<String, dynamic>>
          >(
            ipSetReferences,
            (value) =>
                pulumi.Input.encodeMapValues<
                  IPSetReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSetReferences: pulumi.decodeOptionalInput(
        map['ipSetReferences'],
        (value) => pulumi.decodeObjectMap(value, IPSetReference.fromMap),
      ),
    );
  }
}
