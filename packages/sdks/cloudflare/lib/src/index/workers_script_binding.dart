// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_script_binding_outbound.dart';
import 'workers_script_binding_retry.dart';
import 'workers_script_binding_simple.dart';

class const WorkersScriptBinding({
  /// Algorithm-specific key parameters. [Learn more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#algorithm).
  final pulumi.Input<String?>? algorithm,

  /// List of allowed destination addresses.
  final pulumi.Input<List<String>?>? allowedDestinationAddresses,

  /// List of allowed sender addresses.
  final pulumi.Input<List<String>?>? allowedSenderAddresses,

  /// ID of the Flagship app to bind to for feature flag evaluation.
  final pulumi.Input<String?>? appId,

  /// R2 bucket to bind to.
  final pulumi.Input<String?>? bucketName,

  /// Identifier of the certificate to bind to.
  final pulumi.Input<String?>? certificateId,

  /// The exported class name of the Durable Object.
  final pulumi.Input<String?>? className,

  /// Identifier of the D1 database to bind to.
  final pulumi.Input<String?>? databaseId,

  /// The name of the dataset to bind to.
  final pulumi.Input<String?>? dataset,

  /// Destination address for the email.
  final pulumi.Input<String?>? destinationAddress,

  /// The dispatch namespace the Durable Object script belongs to.
  final pulumi.Input<String?>? dispatchNamespace,

  /// Entrypoint to invoke on the target Worker.
  final pulumi.Input<String?>? entrypoint,

  /// The environment of the scriptName to bind to.
  final pulumi.Input<String?>? environment,

  /// Data format of the key. [Learn more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#format).
  /// Available values: "raw", "pkcs8", "spki", "jwk".
  final pulumi.Input<String?>? format,

  /// Identifier of the D1 database to bind to.
  final pulumi.Input<String?>? id,

  /// Name of the Vectorize index to bind to.
  final pulumi.Input<String?>? indexName,

  /// The user-chosen instance name. Must exist at deploy time. The worker can search, chat, update, and manage items/jobs on this instance.
  final pulumi.Input<String?>? instanceName,

  /// JSON data to use.
  final pulumi.Input<String?>? json,

  /// The [jurisdiction](https://developers.cloudflare.com/r2/reference/data-location/#jurisdictional-restrictions) of the R2 bucket.
  /// Available values: "eu", "fedramp", "fedramp-high", "us".
  final pulumi.Input<String?>? jurisdiction,

  /// Base64-encoded key data. Required if `format` is "raw", "pkcs8", or "spki".
  final pulumi.Input<String?>? keyBase64,

  /// Key data in [JSON Web Key](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#json_web_key) format. Required if `format` is "jwk".
  final pulumi.Input<String?>? keyJwk,

  /// A JavaScript variable name for the binding.
  required final pulumi.Input<String> name,

  /// The namespace the instance belongs to. Defaults to "default" if omitted. Customers who don't use namespaces can simply omit this field.
  final pulumi.Input<String?>? namespace,

  /// Namespace identifier tag.
  final pulumi.Input<String?>? namespaceId,

  /// Identifier of the network to bind to. Only "cf1:network" is currently supported. Mutually exclusive with tunnel_id.
  final pulumi.Input<String?>? networkId,

  /// The old name of the inherited binding. If set, the binding will be renamed from `oldName` to `name` in the new version. If not set, the binding will keep the same name between versions.
  final pulumi.Input<String?>? oldName,

  /// Outbound worker.
  final pulumi.Input<WorkersScriptBindingOutbound?>? outbound,

  /// The name of the file containing the data content. Only accepted for `service worker syntax` Workers.
  final pulumi.Input<String?>? part,

  /// Name of the Pipeline to bind to.
  final pulumi.Input<String?>? pipeline,

  /// Name of the Queue to bind to.
  final pulumi.Input<String?>? queueName,

  /// Retry policy for calls made to the Durable Object through this binding. Omitted or null properties use the runtime defaults. These limits are upper bounds and do not enable retries for otherwise ineligible calls.
  final pulumi.Input<WorkersScriptBindingRetry?>? retry,

  /// The script where the Durable Object is defined, if it is external to this Worker.
  final pulumi.Input<String?>? scriptName,

  /// Name of the secret in the store.
  final pulumi.Input<String?>? secretName,

  /// Name of Worker to bind to.
  final pulumi.Input<String?>? service,

  /// Identifier of the VPC service to bind to.
  final pulumi.Input<String?>? serviceId,

  /// A simple rate limit.
  final pulumi.Input<WorkersScriptBindingSimple?>? simple,

  /// ID of the store containing the secret.
  final pulumi.Input<String?>? storeId,

  /// ID of a K2 stream owned by the account deploying the Worker.
  final pulumi.Input<String?>? stream,

  /// The text value to use.
  final pulumi.Input<String?>? text,

  /// UUID of the Cloudflare Tunnel to bind to. Mutually exclusive with network_id.
  final pulumi.Input<String?>? tunnelId,

  /// The kind of resource that the binding provides.
  /// Available values: "ai", "ai*search", "ai*search*namespace", "messaging", "analytics*engine", "artifacts", "assets", "browser", "d1", "data*blob", "dispatch*namespace", "durable*object*namespace", "hyperdrive", "inherit", "images", "json", "kv*namespace", "media", "mtls*certificate", "plain*text", "pipelines", "k2", "queue", "ratelimit", "r2*bucket", "secret*text", "send*email", "service", "text*blob", "vectorize", "version*metadata", "secrets*store*secret", "flagship", "secret*key", "workflow", "wasm*module", "vpc*service", "vpc*network", "workerLoader".
  required final pulumi.Input<String> type,

  /// Allowed operations with the key. [Learn more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#keyUsages).
  final pulumi.Input<List<String>?>? usages,

  /// Identifier for the version to inherit the binding from. This can be a version ID, or the literal "latest" to inherit from the most recently uploaded version, which may not be the deployed version. Defaults to "latest". Only the Workers API version endpoints under `/accounts/{account_id}/workers/workers/{worker_id}/versions` accept a version ID. Other endpoints, including script upload and script version upload, accept only "latest" and reject a version ID with error 10057.
  final pulumi.Input<String?>? versionId,

  /// Name of the Workflow to bind to.
  final pulumi.Input<String?>? workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'allowedDestinationAddresses': ?allowedDestinationAddresses,
      'allowedSenderAddresses': ?allowedSenderAddresses,
      'appId': ?appId,
      'bucketName': ?bucketName,
      'certificateId': ?certificateId,
      'className': ?className,
      'databaseId': ?databaseId,
      'dataset': ?dataset,
      'destinationAddress': ?destinationAddress,
      'dispatchNamespace': ?dispatchNamespace,
      'entrypoint': ?entrypoint,
      'environment': ?environment,
      'format': ?format,
      'id': ?id,
      'indexName': ?indexName,
      'instanceName': ?instanceName,
      'json': ?json,
      'jurisdiction': ?jurisdiction,
      'keyBase64': ?keyBase64,
      'keyJwk': ?keyJwk,
      'name': name,
      'namespace': ?namespace,
      'namespaceId': ?namespaceId,
      'networkId': ?networkId,
      'oldName': ?oldName,
      'outbound':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptBindingOutbound,
            Map<String, dynamic>
          >(outbound, (value) => value.toMap()),
      'part': ?part,
      'pipeline': ?pipeline,
      'queueName': ?queueName,
      'retry':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptBindingRetry,
            Map<String, dynamic>
          >(retry, (value) => value.toMap()),
      'scriptName': ?scriptName,
      'secretName': ?secretName,
      'service': ?service,
      'serviceId': ?serviceId,
      'simple':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptBindingSimple,
            Map<String, dynamic>
          >(simple, (value) => value.toMap()),
      'storeId': ?storeId,
      'stream': ?stream,
      'text': ?text,
      'tunnelId': ?tunnelId,
      'type': type,
      'usages': ?usages,
      'versionId': ?versionId,
      'workflowName': ?workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(
        map['algorithm'],
        pulumi.decodeString,
      ),
      allowedDestinationAddresses: pulumi.decodeOptionalInput(
        map['allowedDestinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedSenderAddresses: pulumi.decodeOptionalInput(
        map['allowedSenderAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      className: pulumi.decodeOptionalInput(
        map['className'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      dataset: pulumi.decodeOptionalInput(map['dataset'], pulumi.decodeString),
      destinationAddress: pulumi.decodeOptionalInput(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      dispatchNamespace: pulumi.decodeOptionalInput(
        map['dispatchNamespace'],
        pulumi.decodeString,
      ),
      entrypoint: pulumi.decodeOptionalInput(
        map['entrypoint'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      indexName: pulumi.decodeOptionalInput(
        map['indexName'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      json: pulumi.decodeOptionalInput(map['json'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      keyBase64: pulumi.decodeOptionalInput(
        map['keyBase64'],
        pulumi.decodeString,
      ),
      keyJwk: pulumi.decodeOptionalInput(map['keyJwk'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeOptionalInput(
        map['networkId'],
        pulumi.decodeString,
      ),
      oldName: pulumi.decodeOptionalInput(map['oldName'], pulumi.decodeString),
      outbound: pulumi.decodeOptionalObjectInput(
        map['outbound'],
        WorkersScriptBindingOutbound.fromMap,
      ),
      part: pulumi.decodeOptionalInput(map['part'], pulumi.decodeString),
      pipeline: pulumi.decodeOptionalInput(
        map['pipeline'],
        pulumi.decodeString,
      ),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      retry: pulumi.decodeOptionalObjectInput(
        map['retry'],
        WorkersScriptBindingRetry.fromMap,
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
      simple: pulumi.decodeOptionalObjectInput(
        map['simple'],
        WorkersScriptBindingSimple.fromMap,
      ),
      storeId: pulumi.decodeOptionalInput(map['storeId'], pulumi.decodeString),
      stream: pulumi.decodeOptionalInput(map['stream'], pulumi.decodeString),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      usages: pulumi.decodeOptionalInput(
        map['usages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
      workflowName: pulumi.decodeOptionalInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
