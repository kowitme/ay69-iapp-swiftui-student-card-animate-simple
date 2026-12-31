//iAppSilpakorn, iOS Class, 31 Dec. 2026

import SwiftUI
import CoreImage.CIFilterBuiltins

struct ContentView: View {
    var body: some View {
        NavigationStack{
            ZStack{
                background
                ScrollView {
                    VStack(spacing: 24) {
                        card2
                        card1
                    }
                    .padding(.horizontal, 40)   //ซ้าย-ขวากว้างขึ้น
                    .padding(.vertical)         //บน-ล่างใช้ค่ามาตรฐาน
                } // end ScrollView
            }
            .navigationTitle("บัตรนักศึกษาสุดว้าว")
            //.navigationBarTitleDisplayMode(.inline)
        }
        
    }
    
    var background: some View {
        TimelineView(.animation()){
            context in
            let seconds = context.date.timeIntervalSinceReferenceDate
            let wave = (sin(seconds * .pi / 3) + 1) / 2
            
            LinearGradient(
                colors: [.purple.opacity(0.2), .pink.opacity(0.2), .blue .opacity(0.2)],
                startPoint: UnitPoint(x: 0, y: 1-wave),
                endPoint: UnitPoint(x: 1, y: wave)
            )
            .ignoresSafeArea()
        }
    }
    
    var card1: some View{
        VStack{
            HStack{
                Image("Albert_Einstein_Head_cleaned")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
                    .background (.orange)
                
                VStack (alignment: .leading) {
                    Text("อัลเบิร์ต")
                        .font(.title)
                        .foregroundColor(.blue)
                        .multilineTextAlignment(.leading)
                    Text("ไอน์สไตน์")
                }
                .background (.green)
            }
            .padding(30)
            .background (.red)
            
            VStack {
                Text("StudentID")
                    .font(.caption)
                Image(uiImage: makeQRCode(from: "991310098"))
                    .interpolation(.none)
                    .resizable()
                    .frame(width: 150, height: 150)
                Text("991310098")
                    .font(.caption)
            }
            .padding()
            .background (.yellow)
        }
        .frame(maxWidth: .infinity)
        .background(.indigo)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(radius: 10)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.black, lineWidth: 3)
        )
    }
    
    var card2: some View{
        VStack{
            HStack{
                Image("Marie_Curie_c._1920s")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
                //.background (.orange)
                
                VStack (alignment: .leading) {
                    Text("มารี")
                        .font(.title)
                        .foregroundColor(.blue)
                        .multilineTextAlignment(.leading)
                    Text("สกวอดอฟสกา-กูว์รี")
                }
                //.background (.green)
            }
            .padding(30)
            //.background (.red)
            
            VStack {
                Text("StudentID")
                    .font(.caption)
                Image(uiImage: makeQRCode(from: "991310099"))
                    .interpolation(.none)
                    .resizable()
                    .frame(width: 150, height: 150)
                Text("991310099")
                    .font(.caption)
            }
            .padding()
            //.background (.yellow)
        }
        .frame(maxWidth: .infinity)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(radius: 10)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.black, lineWidth: 3)
        )
        
    }
    
    func makeQRCode(from text: String) -> UIImage {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(text.utf8)
        
        if let output = filter.outputImage,
           let cgImage = context.createCGImage(output, from: output.extent)
        {
            return UIImage(cgImage: cgImage)
        }
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
}

#Preview {
    ContentView()
}
