// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustResourceLibraryApplicationFilter({
  /// Return only the listed properties on each application, as a comma-separated list.
  /// Use this to keep responses small when you only need part of each application, for
  /// example populating a picker with `fields=id,name` instead of downloading every
  /// hostname and IP subnet.
  final pulumi.Input<String?>? fields,

  /// Filter applications using `key:value` format. Supported filter keys:
  /// - `name`: application name (for example, `name:HR`).
  /// - `id`: application ID (for example, `id:498`).
  /// - `humanId`: human-readable ID (for example, `human_id:HR`).
  /// - `hostname`: hostname or support domain (for example, `hostname:portal.example.com`).
  /// - `source`: application source name (for example, `source:cloudflare`).
  /// - `ipSubnet`: CIDR containment; returns applications where a stored subnet contains the search value (for example, `ip_subnet:10.0.1.5/32` matches `10.0.0.0/16`).
  /// - `categoryId`: category ID (for example, `category_id:12`).
  /// - `categoryName`: category name (for example, `category_name:HR`).
  /// - `supported`: supported Cloudflare product. Values: `GATEWAY`, `ACCESS`, `CASB`.
  /// - `reviewStatus`: account-specific Gateway review status. Values: `approved`, `unapproved`, `inReview`, `unreviewed`.
  final pulumi.Input<String?>? filter,

  /// Number of results to return. Defaults to 25; values are clamped to 1–250.
  required final pulumi.Input<int> limit,

  /// Find complete, case-insensitive application name mentions in a phrase or
  /// rule sentence. Misspelled names do not match. Returns matching applications
  /// ranked by relevance. Must be between 2 and 1000 characters, with no control
  /// characters other than tab and line breaks. Uses the same
  /// filters, fields, and pagination as listing. `search` cannot be combined
  /// with lookup. Results are ranked by relevance, so `orderBy` is ignored.
  /// To keep the text out of URLs, send it to `POST .../applications/lookup` instead.
  final pulumi.Input<String?>? lookup,

  /// Number of results to skip. Defaults to 0; negative values are clamped to 0. Ignored when `cursor` is provided.
  required final pulumi.Input<int> offset,

  /// Order results using field:direction format. Supported fields are name, id, human_id,
  /// category_id, application_type, application_confidence_score, and gen_ai_score.
  /// Supported directions are asc and desc. name and applicationType ignore the case of
  /// the letters A to Z, and ties sort by id. Ignored when search is provided; results are
  /// ranked by relevance instead. Also ignored when lookup is provided.
  final pulumi.Input<String?>? orderBy,

  /// Fuzzy search across application name and hostnames. Results are ranked by relevance. Must be between 2 and 200 characters. Can be combined with filter parameters.
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields': ?fields,
      'filter': ?filter,
      'limit': limit,
      'lookup': ?lookup,
      'offset': offset,
      'orderBy': ?orderBy,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeOptionalInput(map['fields'], pulumi.decodeString),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeInt),
      lookup: pulumi.decodeOptionalInput(map['lookup'], pulumi.decodeString),
      offset: pulumi.decodeInput(map['offset'], pulumi.decodeInt),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
