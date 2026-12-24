// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityTrustedDomainsListResult({
  required final pulumi.Input<String> comments,
  required final pulumi.Input<String> createdAt,

  /// Trusted domain identifier
  required final pulumi.Input<String> id,

  /// Select to prevent recently registered domains from triggering a Suspicious or Malicious disposition.
  required final pulumi.Input<bool> isRecent,

  /// Whether `pattern` is a regular expression instead of a literal domain.
  required final pulumi.Input<bool> isRegex,

  /// Select for partner or other approved domains that have similar spelling to your connected domains. Prevents listed domains from triggering a Spoof disposition.
  required final pulumi.Input<bool> isSimilarity,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  required final pulumi.Input<String> lastModified,
  required final pulumi.Input<String> modifiedAt,

  /// The domain pattern to trust, e.g. `example.com`.
  required final pulumi.Input<String> pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comments': comments,
      'createdAt': createdAt,
      'id': id,
      'isRecent': isRecent,
      'isRegex': isRegex,
      'isSimilarity': isSimilarity,
      'lastModified': lastModified,
      'modifiedAt': modifiedAt,
      'pattern': pattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comments: pulumi.decodeInput(map['comments'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isRecent: pulumi.decodeInput(map['isRecent'], pulumi.decodeBool),
      isRegex: pulumi.decodeInput(map['isRegex'], pulumi.decodeBool),
      isSimilarity: pulumi.decodeInput(map['isSimilarity'], pulumi.decodeBool),
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
    );
  }
}
