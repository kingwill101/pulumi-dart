// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_domain_serve_redirect.dart';

class const AppHostingDomainServe({
  /// Specifies redirect behavior for a domain.
  /// Structure is documented below.
  final pulumi.Input<AppHostingDomainServeRedirect?>? redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'redirect':
          ?pulumi.Input.mapOptionalInputValue<
            AppHostingDomainServeRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirect: pulumi.decodeOptionalObjectInput(
        map['redirect'],
        AppHostingDomainServeRedirect.fromMap,
      ),
    );
  }
}
