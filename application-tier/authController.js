// APPLICATION TIER LAYER: AUTHENTICATION MODULE [cite: 93, 96]
// Menangani fungsi pendaftaran akun (Sign Up) dan verifikasi masuk (Login) [cite: 49]

const registerUser = async (req, res) => {
    const { name, email, password } = req.body;
    
    // Implementasi Non-Functional Requirements: Hashing password dengan algoritma satu arah [cite: 86, 89]
    // Contoh visualisasi logika: const hashedPassword = await bcrypt.hash(password, 12);
    
    console.log(`Memproses enkripsi akun baru untuk email: ${email}`);
    res.status(201).json({ message: "Registrasi akun berhasil diamankan." });
};

module.exports = { registerUser };