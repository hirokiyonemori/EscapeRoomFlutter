import 'dart:convert';
import 'package:flutter/services.dart';

class CSVReader {
  static Future<List<Map<String, String>>> loadCSV(String assetPath) async {
    try {
      final String csvString = await rootBundle.loadString(assetPath);
      final List<String> lines = csvString.split('\n');
      
      if (lines.isEmpty) return [];
      
      // ヘッダー行を取得
      final List<String> headers = _parseCSVLine(lines[0]);
      
      // データ行を処理
      final List<Map<String, String>> data = [];
      for (int i = 1; i < lines.length; i++) {
        final String line = lines[i].trim();
        if (line.isEmpty) continue;
        
        final List<String> values = _parseCSVLine(line);
        if (values.length != headers.length) continue;
        
        final Map<String, String> row = {};
        for (int j = 0; j < headers.length; j++) {
          row[headers[j]] = values[j];
        }
        data.add(row);
      }
      
      return data;
    } catch (e) {
      print('Error loading CSV from $assetPath: $e');
      return [];
    }
  }
  
  static List<String> _parseCSVLine(String line) {
    final List<String> result = [];
    bool inQuotes = false;
    String currentField = '';
    
    for (int i = 0; i < line.length; i++) {
      final String char = line[i];
      
      if (char == '"') {
        inQuotes = !inQuotes;
      } else if (char == ',' && !inQuotes) {
        result.add(currentField.trim());
        currentField = '';
      } else {
        currentField += char;
      }
    }
    
    result.add(currentField.trim());
    return result;
  }
}

