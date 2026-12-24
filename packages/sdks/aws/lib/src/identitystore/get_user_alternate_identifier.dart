// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_alternate_identifier_external_id.dart';
import 'get_user_alternate_identifier_unique_attribute.dart';

class const GetUserAlternateIdentifier({
  /// Configuration block for filtering by the identifier issued by an external identity provider. Detailed below.
  final pulumi.Input<GetUserAlternateIdentifierExternalId?>? externalId,

  /// An entity attribute that's unique to a specific entity. Detailed below.
  ///
  /// &gt; Exactly one of the above arguments must be provided.
  final pulumi.Input<GetUserAlternateIdentifierUniqueAttribute?>?
  uniqueAttribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalId':
          ?pulumi.Input.mapOptionalInputValue<
            GetUserAlternateIdentifierExternalId,
            Map<String, dynamic>
          >(externalId, (value) => value.toMap()),
      'uniqueAttribute':
          ?pulumi.Input.mapOptionalInputValue<
            GetUserAlternateIdentifierUniqueAttribute,
            Map<String, dynamic>
          >(uniqueAttribute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalId: pulumi.decodeOptionalObjectInput(
        map['externalId'],
        GetUserAlternateIdentifierExternalId.fromMap,
      ),
      uniqueAttribute: pulumi.decodeOptionalObjectInput(
        map['uniqueAttribute'],
        GetUserAlternateIdentifierUniqueAttribute.fromMap,
      ),
    );
  }
}
