// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneSubscriptionRatePlan({
  /// The currency applied to the rate plan subscription.
  final pulumi.Input<String?>? currency,

  /// Whether this rate plan is managed externally from Cloudflare.
  final pulumi.Input<bool?>? externallyManaged,

  /// The ID of the rate plan.
  /// Available values: "free", "lite", "pro", "pro*plus", "business", "enterprise", "partners*free", "partners*pro", "partners*business", "partners*enterprise", "partners*ent".
  final pulumi.Input<String?>? id,

  /// Whether a rate plan is enterprise-based (or newly adopted term contract).
  final pulumi.Input<bool?>? isContract,

  /// The full name of the rate plan.
  final pulumi.Input<String?>? publicName,

  /// The scope that this rate plan applies to.
  final pulumi.Input<String?>? scope,

  /// The list of sets this rate plan applies to. Returns array of strings.
  final pulumi.Input<List<String>?>? sets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currency': ?currency,
      'externallyManaged': ?externallyManaged,
      'id': ?id,
      'isContract': ?isContract,
      'publicName': ?publicName,
      'scope': ?scope,
      'sets': ?sets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      externallyManaged: pulumi.decodeOptionalInput(
        map['externallyManaged'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isContract: pulumi.decodeOptionalInput(
        map['isContract'],
        pulumi.decodeBool,
      ),
      publicName: pulumi.decodeOptionalInput(
        map['publicName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      sets: pulumi.decodeOptionalInput(
        map['sets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
