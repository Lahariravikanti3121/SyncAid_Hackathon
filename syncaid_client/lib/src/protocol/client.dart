/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:syncaid_client/src/protocol/listing.dart' as _ioczaguh;
import 'package:syncaid_client/src/protocol/operation.dart' as _i6x5wraf;
import 'package:syncaid_client/src/protocol/room_settings.dart' as _i5nrsqzi;
import 'package:syncaid_client/src/protocol/snapshot.dart' as _iobf4i7b;
import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointGuest extends _isc.EndpointRef {
  EndpointGuest(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'guest';

  _ida.Future<String> issue() => caller.callServerEndpoint<String>(
    'guest',
    'issue',
    {},
  );
}

/// {@category Endpoint}
class EndpointAid extends _isc.EndpointRef {
  EndpointAid(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'aid';

  _ida.Future<List<_ioczaguh.Listing>> directory() =>
      caller.callServerEndpoint<List<_ioczaguh.Listing>>(
        'aid',
        'directory',
        {},
      );

  _ida.Future<String> createRoom(
    String nickname,
    _i5nrsqzi.RoomSettings settings,
  ) => caller.callServerEndpoint<String>(
    'aid',
    'createRoom',
    {
      'nickname': nickname,
      'settings': settings,
    },
  );

  _ida.Future<String> joinRoom(
    String code,
    String nickname,
    String role,
  ) => caller.callServerEndpoint<String>(
    'aid',
    'joinRoom',
    {
      'code': code,
      'nickname': nickname,
      'role': role,
    },
  );

  _ida.Future<String> invitation(
    String code,
    String role,
  ) => caller.callServerEndpoint<String>(
    'aid',
    'invitation',
    {
      'code': code,
      'role': role,
    },
  );

  _ida.Future<void> act(
    String code,
    _i6x5wraf.Operation op,
  ) => caller.callServerEndpoint<void>(
    'aid',
    'act',
    {
      'code': code,
      'op': op,
    },
  );

  _ida.Future<_iobf4i7b.Snapshot> state(String code) =>
      caller.callServerEndpoint<_iobf4i7b.Snapshot>(
        'aid',
        'state',
        {'code': code},
      );

  _ida.Stream<_iobf4i7b.Snapshot> watch(String code) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iobf4i7b.Snapshot>,
        _iobf4i7b.Snapshot
      >(
        'aid',
        'watch',
        {'code': code},
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointGuest guest = EndpointGuest(this);

  late final EndpointAid aid = EndpointAid(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'guest': guest,
    'aid': aid,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
