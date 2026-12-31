import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class IPChecker extends StatefulWidget {
  @override
  _IPCheckerState createState() => _IPCheckerState();
}

class _IPCheckerState extends State<IPChecker> {
  String? _ipInfo;
  bool _loading = false;

  Future<void> checkIP() async {
    setState(() {
      _loading = true;
    });

    try {
      final response = await http.get(Uri.parse('http://ip-api.com/json'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _ipInfo = 'IP: ${data['query']}, Location: ${data['city']}, ${data['country']}';
        });
      } else {
        setState(() {
          _ipInfo = 'Failed to fetch IP data';
        });
      }
    } catch (e) {
      setState(() {
        _ipInfo = 'Error: $e';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('IP Checker'),
      ),
      body: Center(
        child: _loading
            ? CircularProgressIndicator()
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_ipInfo != null) Text(_ipInfo!),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: checkIP,
              child: Text('Check IP'),
            ),
          ],
        ),
      ),
    );
  }
}
