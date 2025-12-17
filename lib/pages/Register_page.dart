import 'package:flutter/material.dart';

class AppStructure extends StatefulWidget {
  const AppStructure({super.key});

  @override
  State<AppStructure> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<AppStructure> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _studentIdController = TextEditingController();
  final TextEditingController _likesController = TextEditingController();

  String? _selectedYear;
  String? _selectedFaculty;
  String? _selectedMajor;
  String? _selectedGender;
  String? _selectedProgram;
  bool _receiveNews = true;
  bool _confirmDetails = false;

  final Map<String, List<String>> _tsuPhatthalungData = {
    'คณะวิทยาศาสตร์และนวัตกรรมดิจิทัล': ['วิทยาการคอมพิวเตอร์', 'เทคโนโลยีสารสนเทศ', 'วิทยาศาสตร์การวิเคราะห์และเทคโนโลยีความงาม', 'คณิตศาสตร์', 'เคมี', 'ชีววิทยา', 'วาริชศาสตร์', 'วิทยาศาสตร์สิ่งแวดล้อม'],
    'คณะเทคโนโลยีและการพัฒนาชุมชน': ['เกษตรศาสตร์', 'สัตวศาสตร์', 'วิทยาศาสตร์การอาหารและทรัพยากรเกษตร', 'การพัฒนาชุมชน'],
    'คณะสาธารณสุขศาสตร์': ['สาธารณสุขชุมชน', 'อาชีวอนามัยและความปลอดภัย', 'การจัดการโรงพยาบาล'],
    'คณะพยาบาลศาสตร์': ['พยาบาลศาสตรบัณฑิต'],
    'คณะอุตสาหกรรมเกษตรและชีวภาพ': ['เทคโนโลยีเครื่องสำอางและผลิตภัณฑ์เสริมอาหาร', 'เทคโนโลยีชีวภาพ', 'อุตสาหกรรมเกษตร'],
    'คณะวิศวกรรมศาสตร์': ['วิศวกรรมเกษตรและชีวภาพ', 'วิศวกรรมพลังงาน', 'วิศวกรรมเมคาทรอนิกส์'],
    'คณะนิติศาสตร์': ['นิติศาสตรบัณฑิต'],
    'คณะบริหารธุรกิจและเศรษฐศาสตร์': ['การบัญชี', 'การบริหารธุรกิจ', 'เศรษฐศาสตร์'],
  };

  void _clearAllFields() {
    _formKey.currentState?.reset();
    setState(() {
      _nameController.clear();
      _studentIdController.clear();
      _likesController.clear();
      _selectedYear = null;
      _selectedProgram = null;
      _selectedFaculty = null;
      _selectedMajor = null;
      _selectedGender = null;
      _receiveNews = true;
      _confirmDetails = false;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _studentIdController.dispose();
    _likesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // สีพื้นหลังเทาอ่อนๆ สบายตา
      appBar: AppBar(
        title: const Text("ลงทะเบียน มทษ. พัทลุง", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        // ใช้ Gradient สำหรับ AppBar
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.purple, Colors.red],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. ชื่อ - นามสกุล (สีฟ้า) และ รหัสนิสิต (สีน้ำเงิน)
                Row(
                  children: [
                    Expanded(flex: 2, child: _buildInputSection("ชื่อ - นามสกุล", _nameController, const Color(0xFFE3F2FD))),
                    const SizedBox(width: 15),
                    Expanded(flex: 1, child: _buildInputSection("รหัสนิสิต", _studentIdController, const Color(0xFFE8EAF6))),
                  ],
                ),
                const SizedBox(height: 20),

                // 2. เพศ (สีเขียวอ่อน)
                _buildLabel("ระบุเพศ", Colors.green[700]!),
                Row(
                  children: [
                    Expanded(child: RadioListTile<String>(activeColor: Colors.green, title: const Text("ชาย"), value: "ชาย", groupValue: _selectedGender, onChanged: (val) => setState(() => _selectedGender = val))),
                    Expanded(child: RadioListTile<String>(activeColor: Colors.pink, title: const Text("หญิง"), value: "หญิง", groupValue: _selectedGender, onChanged: (val) => setState(() => _selectedGender = val))),
                  ],
                ),
                const SizedBox(height: 15),

                // 3. ชั้นปี (สีส้มอ่อน)
                _buildLabel("เลือกชั้นปีที่กำลังศึกษา", Colors.orange[800]!),
                _buildDropdown(value: _selectedYear, hint: "เลือกชั้นปี", items: ['ปี 1', 'ปี 2', 'ปี 3', 'ปี 4'], color: const Color(0xFFFFF3E0), onChanged: (val) => setState(() => _selectedYear = val)),
                const SizedBox(height: 20),

                // 4. หลักสูตร (สีเหลือง/แดง)
                _buildLabel("เลือกหลักสูตรที่ศึกษา", Colors.blueGrey[800]!),
                Row(
                  children: [
                    Expanded(child: _buildProgramButton("ภาคปกติ", Colors.amber[400]!)),
                    const SizedBox(width: 10),
                    Expanded(child: _buildProgramButton("เทียบโอน", Colors.cyan[400]!)),
                  ],
                ),
                const SizedBox(height: 20),

                // 5. คณะ (สีม่วงอ่อน) และ สาขา (สีชมพูอ่อน)
                _buildLabel("เลือกคณะ", Colors.purple[700]!),
                _buildDropdown(value: _selectedFaculty, hint: "เลือกคณะ", items: _tsuPhatthalungData.keys.toList(), color: const Color(0xFFF3E5F5), onChanged: (val) { setState(() { _selectedFaculty = val; _selectedMajor = null; }); }),
                const SizedBox(height: 15),
                _buildLabel("เลือกสาขาวิชา", Colors.pink[700]!),
                _buildDropdown(value: _selectedMajor, hint: "เลือกสาขาวิชา", items: _selectedFaculty != null ? _tsuPhatthalungData[_selectedFaculty!]! : [], color: const Color(0xFFFCE4EC), onChanged: (val) => setState(() => _selectedMajor = val)),
                const SizedBox(height: 20),

                // 6. สิ่งที่ชอบ (สีเขียวมิ้นต์)
                _buildInputSection("สิ่งที่ชอบ / ความสนใจ", _likesController, const Color(0xFFE0F2F1)),
                const SizedBox(height: 15),

                // 7. รับข่าวสาร
                SwitchListTile(title: const Text("รับข่าวสารทางอีเมล", style: TextStyle(fontWeight: FontWeight.bold)), value: _receiveNews, activeColor: Colors.purple, onChanged: (bool value) => setState(() => _receiveNews = value)),

                const Divider(thickness: 2),

                // 8. ยืนยันข้อมูล
                CheckboxListTile(
                  title: const Text("ยืนยันข้อมูลถูกต้อง", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                  value: _confirmDetails,
                  activeColor: Colors.blue,
                  onChanged: (bool? value) => setState(() => _confirmDetails = value ?? false),
                ),
                const SizedBox(height: 20),

                // 9. ปุ่มสีรุ้ง
                Row(
                  children: [
                    Expanded(child: _buildButton("ยืนยันข้อมูล", _confirmDetails ? Colors.green[600]! : Colors.grey, () { /* Logic เดิม */ })),
                    const SizedBox(width: 20),
                    Expanded(child: _buildButton("ล้างข้อมูล", Colors.red[400]!, _clearAllFields)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor), textAlign: TextAlign.left),
    );
  }

  Widget _buildProgramButton(String name, Color color) {
    bool isSelected = _selectedProgram == name;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : Colors.white,
        foregroundColor: isSelected ? Colors.white : Colors.black87,
        side: BorderSide(color: color, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
      ),
      onPressed: () => setState(() => _selectedProgram = name),
      child: Text(name),
    );
  }

  Widget _buildDropdown({required String? value, required String hint, required List<String> items, required Color color, required ValueChanged<String?> onChanged}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.black12)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value, isExpanded: true, hint: Text(hint),
          items: items.map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
          onChanged: onChanged
        )
      )
    );
  }

  Widget _buildInputSection(String label, TextEditingController controller, Color fillColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, Colors.black87),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            fillColor: fillColor, filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15)
          )
        )
      ]
    );
  }

  Widget _buildButton(String text, Color color, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))]
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color, foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
        ),
        child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
      ),
    );
  }
}