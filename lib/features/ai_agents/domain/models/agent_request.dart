import 'package:equatable/equatable.dart';

/// Represents a request to an AI agent.
class AgentRequest extends Equatable {
  const AgentRequest({
    required this.agentType,
    required this.userId,
    required this.context,
    this.payload = const {},
  });

  final String agentType;
  final String userId;
  final Map<String, dynamic> context;
  final Map<String, dynamic> payload;

  @override
  List<Object?> get props => [agentType, userId, context, payload];
}

/// Represents a response from an AI agent.
class AgentResponse<T> extends Equatable {
  const AgentResponse({
    required this.success,
    this.data,
    this.error,
  });

  final bool success;
  final T? data;
  final String? error;

  @override
  List<Object?> get props => [success, data, error];
}