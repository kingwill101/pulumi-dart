// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPageShieldCookiesListResult({
  required final pulumi.Input<String> domainAttribute,
  required final pulumi.Input<String> expiresAttribute,
  required final pulumi.Input<String> firstSeenAt,
  required final pulumi.Input<String> host,
  required final pulumi.Input<bool> httpOnlyAttribute,

  /// Identifier
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> lastSeenAt,
  required final pulumi.Input<int> maxAgeAttribute,
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<String>> pageUrls,
  required final pulumi.Input<String> pathAttribute,

  /// Available values: "lax", "strict", "none".
  required final pulumi.Input<String> sameSiteAttribute,
  required final pulumi.Input<bool> secureAttribute,

  /// Available values: "firstParty", "unknown".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainAttribute': domainAttribute,
      'expiresAttribute': expiresAttribute,
      'firstSeenAt': firstSeenAt,
      'host': host,
      'httpOnlyAttribute': httpOnlyAttribute,
      'id': id,
      'lastSeenAt': lastSeenAt,
      'maxAgeAttribute': maxAgeAttribute,
      'name': name,
      'pageUrls': pageUrls,
      'pathAttribute': pathAttribute,
      'sameSiteAttribute': sameSiteAttribute,
      'secureAttribute': secureAttribute,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainAttribute: pulumi.decodeInput(
        map['domainAttribute'],
        pulumi.decodeString,
      ),
      expiresAttribute: pulumi.decodeInput(
        map['expiresAttribute'],
        pulumi.decodeString,
      ),
      firstSeenAt: pulumi.decodeInput(map['firstSeenAt'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      httpOnlyAttribute: pulumi.decodeInput(
        map['httpOnlyAttribute'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastSeenAt: pulumi.decodeInput(map['lastSeenAt'], pulumi.decodeString),
      maxAgeAttribute: pulumi.decodeInput(
        map['maxAgeAttribute'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pageUrls: pulumi.decodeInput(
        map['pageUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pathAttribute: pulumi.decodeInput(
        map['pathAttribute'],
        pulumi.decodeString,
      ),
      sameSiteAttribute: pulumi.decodeInput(
        map['sameSiteAttribute'],
        pulumi.decodeString,
      ),
      secureAttribute: pulumi.decodeInput(
        map['secureAttribute'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
