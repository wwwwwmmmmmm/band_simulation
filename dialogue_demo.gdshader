shader_type canvas_item;

// 1. Godot 4 专属：必须先声明我们要抓取屏幕背后的画面
uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;

// 2. 定义可以在右侧面板调节的变量
uniform float lod: hint_range(0.0, 5.0) = 2.5;    // 模糊程度
uniform vec4 mix_color: source_color = vec4(1.0, 1.0, 1.0, 0.3); // 遮罩颜色和透明度

// 3. 注意这里！是 void fragment() 而不是 func fragment()
void fragment() {
    // 获取屏幕背景画面，并应用模糊
    vec4 background = textureLod(screen_texture, SCREEN_UV, lod);
    
    // 将模糊后的背景和我们设置的遮罩颜色混合
    COLOR = mix(background, mix_color, mix_color.a);
}