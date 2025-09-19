import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            // 全螢幕背景
            Color(.systemTeal)
                .ignoresSafeArea()

            // --- 身體（圓滾滾） ---
            Circle()
                .fill(Color.yellow)
                .frame(width: 220, height: 220)
                .offset(y: 60)

            // --- 頭 ---
            Circle()
                .fill(Color.yellow)
                .frame(width: 180, height: 180)
                .offset(y: -40)

            // --- 水手帽（上半圓 + 帽簷） ---
            // 帽頂（用圓形 & 剪裁感）
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.blue)
                .frame(width: 140, height: 60)
                .offset(y: -130)
                .rotationEffect(.degrees(-4))
            // 帽簷（細長的矩形）
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.white)
                .frame(width: 160, height: 18)
                .offset(y: -100)

            // --- 眼睛（白眼 + 黑瞳） ---
            HStack(spacing: 34) {
                Ellipse()
                    .fill(Color.white)
                    .frame(width: 36, height: 48)
                    .overlay(
                        Circle()
                            .fill(Color.black)
                            .frame(width: 12, height: 12)
                            .offset(x: 6, y: -4)
                    )
                Ellipse()
                    .fill(Color.white)
                    .frame(width: 36, height: 48)
                    .overlay(
                        Circle()
                            .fill(Color.black)
                            .frame(width: 12, height: 12)
                            .offset(x: 6, y: -4)
                    )
            }
            .offset(y: -60)

            // --- 嘴巴（上下兩片 + 中間小分隔） ---
            VStack(spacing: 6) {
                Capsule()
                    .fill(Color.orange)
                    .frame(width: 110, height: 48)
                    .overlay(
                        // 上嘴一條亮邊 (使其更立體)
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(Color.orange.opacity(0.6), lineWidth: 0)
                    )
                    .offset(y: 0)

                // 下嘴（較小）
                Capsule()
                    .fill(Color.orange.opacity(0.95))
                    .frame(width: 84, height: 28)
                    .offset(y: -8)
            }
            .offset(y: -10)

            // 嘴巴的中間小縫
            Rectangle()
                .fill(Color(red: 0.15, green: 0.12, blue: 0.1))
                .frame(width: 26, height: 4)
                .cornerRadius(2)
                .offset(y: -2)

            // --- 腳（兩隻小短腳） ---
            HStack(spacing: 48) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.orange)
                    .frame(width: 36, height: 28)
                    .rotationEffect(.degrees(-6))
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.orange)
                    .frame(width: 36, height: 28)
                    .rotationEffect(.degrees(6))
            }
            .offset(y: 170)

            // --- 臉頰微紅（可愛效果） ---
            HStack(spacing: 72) {
                Circle()
                    .fill(Color.pink.opacity(0.35))
                    .frame(width: 20, height: 20)
                Circle()
                    .fill(Color.pink.opacity(0.35))
                    .frame(width: 20, height: 20)
            }
            .offset(y: -30)

            // 角色名稱文字
            Text("貝克鴨")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .shadow(radius: 2)
                .offset(y: 260)
        }
    }
}

#Preview {
    ContentView()
}
