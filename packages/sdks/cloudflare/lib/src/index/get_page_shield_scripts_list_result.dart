// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPageShieldScriptsListResult({
  required final pulumi.Input<String> addedAt,

  /// The cryptomining score of the JavaScript content.
  required final pulumi.Input<int> cryptominingScore,

  /// The dataflow score of the JavaScript content. This field has been deprecated in favour of js*integrity*score.
  required final pulumi.Input<int> dataflowScore,
  required final pulumi.Input<bool> domainReportedMalicious,

  /// The timestamp of when the script was last fetched.
  required final pulumi.Input<String> fetchedAt,
  required final pulumi.Input<String> firstPageUrl,
  required final pulumi.Input<String> firstSeenAt,

  /// The computed hash of the analyzed script.
  required final pulumi.Input<String> hash,
  required final pulumi.Input<String> host,

  /// Identifier
  required final pulumi.Input<String> id,

  /// The integrity score of the JavaScript content.
  required final pulumi.Input<int> jsIntegrityScore,
  required final pulumi.Input<String> lastSeenAt,

  /// The magecart score of the JavaScript content.
  required final pulumi.Input<int> magecartScore,
  required final pulumi.Input<List<String>> maliciousDomainCategories,
  required final pulumi.Input<List<String>> maliciousUrlCategories,

  /// The malware score of the JavaScript content.
  required final pulumi.Input<int> malwareScore,

  /// The obfuscation score of the JavaScript content. This field has been deprecated in favour of js*integrity*score.
  required final pulumi.Input<int> obfuscationScore,
  required final pulumi.Input<List<String>> pageUrls,
  required final pulumi.Input<String> url,
  required final pulumi.Input<bool> urlContainsCdnCgiPath,
  required final pulumi.Input<bool> urlReportedMalicious,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedAt': addedAt,
      'cryptominingScore': cryptominingScore,
      'dataflowScore': dataflowScore,
      'domainReportedMalicious': domainReportedMalicious,
      'fetchedAt': fetchedAt,
      'firstPageUrl': firstPageUrl,
      'firstSeenAt': firstSeenAt,
      'hash': hash,
      'host': host,
      'id': id,
      'jsIntegrityScore': jsIntegrityScore,
      'lastSeenAt': lastSeenAt,
      'magecartScore': magecartScore,
      'maliciousDomainCategories': maliciousDomainCategories,
      'maliciousUrlCategories': maliciousUrlCategories,
      'malwareScore': malwareScore,
      'obfuscationScore': obfuscationScore,
      'pageUrls': pageUrls,
      'url': url,
      'urlContainsCdnCgiPath': urlContainsCdnCgiPath,
      'urlReportedMalicious': urlReportedMalicious,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedAt: pulumi.decodeInput(map['addedAt'], pulumi.decodeString),
      cryptominingScore: pulumi.decodeInput(
        map['cryptominingScore'],
        pulumi.decodeInt,
      ),
      dataflowScore: pulumi.decodeInput(map['dataflowScore'], pulumi.decodeInt),
      domainReportedMalicious: pulumi.decodeInput(
        map['domainReportedMalicious'],
        pulumi.decodeBool,
      ),
      fetchedAt: pulumi.decodeInput(map['fetchedAt'], pulumi.decodeString),
      firstPageUrl: pulumi.decodeInput(
        map['firstPageUrl'],
        pulumi.decodeString,
      ),
      firstSeenAt: pulumi.decodeInput(map['firstSeenAt'], pulumi.decodeString),
      hash: pulumi.decodeInput(map['hash'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      jsIntegrityScore: pulumi.decodeInput(
        map['jsIntegrityScore'],
        pulumi.decodeInt,
      ),
      lastSeenAt: pulumi.decodeInput(map['lastSeenAt'], pulumi.decodeString),
      magecartScore: pulumi.decodeInput(map['magecartScore'], pulumi.decodeInt),
      maliciousDomainCategories: pulumi.decodeInput(
        map['maliciousDomainCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maliciousUrlCategories: pulumi.decodeInput(
        map['maliciousUrlCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      malwareScore: pulumi.decodeInput(map['malwareScore'], pulumi.decodeInt),
      obfuscationScore: pulumi.decodeInput(
        map['obfuscationScore'],
        pulumi.decodeInt,
      ),
      pageUrls: pulumi.decodeInput(
        map['pageUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      urlContainsCdnCgiPath: pulumi.decodeInput(
        map['urlContainsCdnCgiPath'],
        pulumi.decodeBool,
      ),
      urlReportedMalicious: pulumi.decodeInput(
        map['urlReportedMalicious'],
        pulumi.decodeBool,
      ),
    );
  }
}
