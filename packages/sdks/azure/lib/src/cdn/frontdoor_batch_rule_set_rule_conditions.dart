// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_batch_rule_set_rule_conditions_client_port.dart';
import 'frontdoor_batch_rule_set_rule_conditions_device_type.dart';
import 'frontdoor_batch_rule_set_rule_conditions_host_name.dart';
import 'frontdoor_batch_rule_set_rule_conditions_http_version.dart';
import 'frontdoor_batch_rule_set_rule_conditions_post_argument.dart';
import 'frontdoor_batch_rule_set_rule_conditions_query_string.dart';
import 'frontdoor_batch_rule_set_rule_conditions_remote_address.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_body.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_cooky.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_file_extension.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_filename.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_header.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_method.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_path.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_scheme.dart';
import 'frontdoor_batch_rule_set_rule_conditions_request_url.dart';
import 'frontdoor_batch_rule_set_rule_conditions_server_port.dart';
import 'frontdoor_batch_rule_set_rule_conditions_socket_address.dart';
import 'frontdoor_batch_rule_set_rule_conditions_ssl_protocol.dart';

class const FrontdoorBatchRuleSetRuleConditions({
  /// One or more `clientPort` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsClientPort>?>?
  clientPorts,

  /// One or more `deviceType` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsDeviceType>?>?
  deviceTypes,

  /// One or more `hostName` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsHostName>?>?
  hostNames,

  /// One or more `httpVersion` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsHttpVersion>?>?
  httpVersions,

  /// One or more `postArgument` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsPostArgument>?>?
  postArguments,

  /// One or more `queryString` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsQueryString>?>?
  queryStrings,

  /// One or more `remoteAddress` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRemoteAddress>?>?
  remoteAddresses,

  /// One or more `requestBody` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRequestBody>?>?
  requestBodies,

  /// One or more `requestCookies` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRequestCooky>?>?
  requestCookies,

  /// One or more `requestFileExtension` blocks as defined below.
  final pulumi.Input<
    List<FrontdoorBatchRuleSetRuleConditionsRequestFileExtension>?
  >?
  requestFileExtensions,

  /// One or more `requestFilename` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRequestFilename>?>?
  requestFilenames,

  /// One or more `requestHeader` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRequestHeader>?>?
  requestHeaders,

  /// One or more `requestMethod` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRequestMethod>?>?
  requestMethods,

  /// One or more `requestPath` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRequestPath>?>?
  requestPaths,

  /// One or more `requestScheme` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRequestScheme>?>?
  requestSchemes,

  /// One or more `requestUrl` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsRequestUrl>?>?
  requestUrls,

  /// One or more `serverPort` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsServerPort>?>?
  serverPorts,

  /// One or more `socketAddress` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsSocketAddress>?>?
  socketAddresses,

  /// One or more `sslProtocol` blocks as defined below.
  final pulumi.Input<List<FrontdoorBatchRuleSetRuleConditionsSslProtocol>?>?
  sslProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsClientPort>,
            List<Map<String, dynamic>>
          >(
            clientPorts,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsClientPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deviceTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsDeviceType>,
            List<Map<String, dynamic>>
          >(
            deviceTypes,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsDeviceType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsHostName>,
            List<Map<String, dynamic>>
          >(
            hostNames,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsHostName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpVersions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsHttpVersion>,
            List<Map<String, dynamic>>
          >(
            httpVersions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsHttpVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'postArguments':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsPostArgument>,
            List<Map<String, dynamic>>
          >(
            postArguments,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsPostArgument,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsQueryString>,
            List<Map<String, dynamic>>
          >(
            queryStrings,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsQueryString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRemoteAddress>,
            List<Map<String, dynamic>>
          >(
            remoteAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRemoteAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestBodies':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestBody>,
            List<Map<String, dynamic>>
          >(
            requestBodies,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestCookies':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestCooky>,
            List<Map<String, dynamic>>
          >(
            requestCookies,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestCooky,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestFileExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestFileExtension>,
            List<Map<String, dynamic>>
          >(
            requestFileExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestFileExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestFilenames':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestFilename>,
            List<Map<String, dynamic>>
          >(
            requestFilenames,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestFilename,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestHeader>,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestMethods':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestMethod>,
            List<Map<String, dynamic>>
          >(
            requestMethods,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestMethod,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestPath>,
            List<Map<String, dynamic>>
          >(
            requestPaths,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestSchemes':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestScheme>,
            List<Map<String, dynamic>>
          >(
            requestSchemes,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestScheme,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestUrls':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsRequestUrl>,
            List<Map<String, dynamic>>
          >(
            requestUrls,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsRequestUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsServerPort>,
            List<Map<String, dynamic>>
          >(
            serverPorts,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsServerPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'socketAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsSocketAddress>,
            List<Map<String, dynamic>>
          >(
            socketAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsSocketAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sslProtocols':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBatchRuleSetRuleConditionsSslProtocol>,
            List<Map<String, dynamic>>
          >(
            sslProtocols,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBatchRuleSetRuleConditionsSslProtocol,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientPorts: pulumi.decodeOptionalInput(
        map['clientPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsClientPort.fromMap,
        ),
      ),
      deviceTypes: pulumi.decodeOptionalInput(
        map['deviceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsDeviceType.fromMap,
        ),
      ),
      hostNames: pulumi.decodeOptionalInput(
        map['hostNames'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsHostName.fromMap,
        ),
      ),
      httpVersions: pulumi.decodeOptionalInput(
        map['httpVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsHttpVersion.fromMap,
        ),
      ),
      postArguments: pulumi.decodeOptionalInput(
        map['postArguments'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsPostArgument.fromMap,
        ),
      ),
      queryStrings: pulumi.decodeOptionalInput(
        map['queryStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsQueryString.fromMap,
        ),
      ),
      remoteAddresses: pulumi.decodeOptionalInput(
        map['remoteAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRemoteAddress.fromMap,
        ),
      ),
      requestBodies: pulumi.decodeOptionalInput(
        map['requestBodies'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestBody.fromMap,
        ),
      ),
      requestCookies: pulumi.decodeOptionalInput(
        map['requestCookies'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestCooky.fromMap,
        ),
      ),
      requestFileExtensions: pulumi.decodeOptionalInput(
        map['requestFileExtensions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestFileExtension.fromMap,
        ),
      ),
      requestFilenames: pulumi.decodeOptionalInput(
        map['requestFilenames'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestFilename.fromMap,
        ),
      ),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestHeader.fromMap,
        ),
      ),
      requestMethods: pulumi.decodeOptionalInput(
        map['requestMethods'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestMethod.fromMap,
        ),
      ),
      requestPaths: pulumi.decodeOptionalInput(
        map['requestPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestPath.fromMap,
        ),
      ),
      requestSchemes: pulumi.decodeOptionalInput(
        map['requestSchemes'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestScheme.fromMap,
        ),
      ),
      requestUrls: pulumi.decodeOptionalInput(
        map['requestUrls'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsRequestUrl.fromMap,
        ),
      ),
      serverPorts: pulumi.decodeOptionalInput(
        map['serverPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsServerPort.fromMap,
        ),
      ),
      socketAddresses: pulumi.decodeOptionalInput(
        map['socketAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsSocketAddress.fromMap,
        ),
      ),
      sslProtocols: pulumi.decodeOptionalInput(
        map['sslProtocols'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBatchRuleSetRuleConditionsSslProtocol.fromMap,
        ),
      ),
    );
  }
}
