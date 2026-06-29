import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/event_model.dart';

class EventService {
  Future<List<Event>> getEvents() async {
    final String response =
        await rootBundle.loadString('assets/data/events.json');

    final List data = json.decode(response);

    return data.map((e) => Event.fromJson(e)).toList();
  }
}