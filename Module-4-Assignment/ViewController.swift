import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var moodLabel: UILabel!
    @IBOutlet weak var moodSlider: UISlider!
    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var savedLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        moodSlider.minimumValue = 0
        moodSlider.maximumValue = 100
        moodSlider.value = 50

        savedLabel.numberOfLines = 0
        updateMoodLabel(for: moodSlider.value)
    }

    @IBAction func sliderChanged(_ sender: UISlider) {
        updateMoodLabel(for: sender.value)
    }

    @IBAction func saveTapped(_ sender: UIButton) {
        let value = Int(moodSlider.value.rounded())
        let mood = moodInfo(for: value)

        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d"
        let dateString = formatter.string(from: datePicker.date)

        savedLabel.text = "On \(dateString), you felt \(mood.emoji)"
    }

    private func updateMoodLabel(for sliderValue: Float) {
        let value = Int(sliderValue.rounded())
        let mood = moodInfo(for: value)
        moodLabel.text = "\(mood.description) \(mood.emoji)"
    }

    private func moodInfo(for value: Int) -> (description: String, emoji: String) {
        switch value {
        case 0...20:
            return ("Very Sad", "😢")
        case 21...40:
            return ("Sad", "🙁")
        case 41...60:
            return ("Neutral", "😐")
        case 61...80:
            return ("Happy", "🙂")
        default:
            return ("Very Happy", "😄")
        }
    }
}
