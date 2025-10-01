import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../db_helper.dart';

class ContactController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  var names = <Map<String, dynamic>>[].obs;
  final _dbHelper = DBHelper();
  final selectedIndex = (-1).obs;
  final isEditing = false.obs;
  final showEditOverlay = false.obs;
  final editNameController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchNames();
  }

  Future<void> fetchNames() async {
    final data = await _dbHelper.getNames();
    names.value = data;
  }

  bool isDuplicateName(String name, {int? excludeIndex}) {
    final lowercaseName = name.toLowerCase().trim();
    for (int i = 0; i < names.length; i++) {
      if (excludeIndex != null && i == excludeIndex) continue;
      if (names[i]['name'].toString().toLowerCase().trim() == lowercaseName) {
        return true;
      }
    }
    return false;
  }

  void showDuplicateMessage() {
    Get.snackbar(
      'Duplicate Name',
      'Contact name already exists!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red[100],
      colorText: Colors.red[800],
      duration: Duration(seconds: 2),
    );
  }

  Future<void> addName() async {
    final text = nameController.text.trim();
    if (text.isEmpty) return;
    
    if (isEditing.value && selectedIndex.value >= 0) {
      // Update existing contact
      if (isDuplicateName(text, excludeIndex: selectedIndex.value)) {
        showDuplicateMessage();
        return;
      }
      final contactId = names[selectedIndex.value]['id'];
      await _dbHelper.updateName(contactId, text);
      cancelEdit();
    } else {
      // Add new contact
      if (isDuplicateName(text)) {
        showDuplicateMessage();
        return;
      }
      await _dbHelper.insertName(text);
    }
    
    nameController.clear();
    fetchNames();
  }

  Future<void> deleteName(int index) async {
    final contactId = names[index]['id'];
    await _dbHelper.deleteName(contactId);
    fetchNames();
  }

  void editName(int index) {
    selectedIndex.value = index;
    editNameController.text = names[index]['name'];
    showEditOverlay.value = true;
  }

  void cancelEdit() {
    selectedIndex.value = -1;
    isEditing.value = false;
    nameController.clear();
  }

  void cancelEditOverlay() {
    showEditOverlay.value = false;
    editNameController.clear();
    selectedIndex.value = -1;
  }

  Future<void> saveEditOverlay() async {
    final text = editNameController.text.trim();
    if (text.isEmpty) return;
    
    // Check for duplicate name (exclude current contact being edited)
    if (isDuplicateName(text, excludeIndex: selectedIndex.value)) {
      showDuplicateMessage();
      return;
    }
    
    final contactId = names[selectedIndex.value]['id'];
    await _dbHelper.updateName(contactId, text);
    
    showEditOverlay.value = false;
    editNameController.clear();
    selectedIndex.value = -1;
    fetchNames();
  }

  @override
  void onClose() {
    nameController.dispose();
    editNameController.dispose();
    super.onClose();
  }
  
}
