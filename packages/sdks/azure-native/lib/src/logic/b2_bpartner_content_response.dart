// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_identity_response.dart';

/// The B2B partner content.
class const B2BPartnerContentResponse({
  /// The list of partner business identities.
  final pulumi.Input<List<BusinessIdentityResponse>?>? businessIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            List<BusinessIdentityResponse>,
            List<Map<String, dynamic>>
          >(
            businessIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  BusinessIdentityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessIdentities: pulumi.decodeOptionalInput(
        map['businessIdentities'],
        (value) =>
            pulumi.decodeObjectList(value, BusinessIdentityResponse.fromMap),
      ),
    );
  }
}
