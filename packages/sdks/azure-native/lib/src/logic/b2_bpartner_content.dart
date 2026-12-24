// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_identity.dart';

/// The B2B partner content.
class const B2BPartnerContent({
  /// The list of partner business identities.
  final pulumi.Input<List<BusinessIdentity>?>? businessIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            List<BusinessIdentity>,
            List<Map<String, dynamic>>
          >(
            businessIdentities,
            (value) =>
                pulumi.Input.encodeList<BusinessIdentity, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessIdentities: pulumi.decodeOptionalInput(
        map['businessIdentities'],
        (value) => pulumi.decodeObjectList(value, BusinessIdentity.fromMap),
      ),
    );
  }
}
