package scoremanager.main;

import java.util.List;

import bean.Student;
import bean.Teacher;
import dao.ClassNumDao;
import dao.StudentDao;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class StudentUpdateAction extends Action {

    @Override
    public void execute(HttpServletRequest req, HttpServletResponse res) throws Exception {

        HttpSession session = req.getSession(); // セッション
        Teacher teacher = (Teacher)session.getAttribute("user");

        // 1. リクエストパラメータの取得（変更対象の学生番号）
        String no = req.getParameter("no");

        // 2. DBからデータ取得
        StudentDao sDao = new StudentDao(); // 学生Dao
        ClassNumDao cNumDao = new ClassNumDao(); // クラス番号Dao
        
        // 学生番号をもとに、その学生の現在の情報を取得
        Student student = sDao.get(no);
        // ログインユーザーの学校コードをもとにクラス番号の一覧を取得
        List<String> classList = cNumDao.filter(teacher.getSchool());

        // 3. レスポンス値をセット
        if (student != null) {
            // 学生が見つかった場合、リクエストにセット
            req.setAttribute("student", student);
            req.setAttribute("class_list", classList);
            
            // 4. JSPへフォワー koド
            req.getRequestDispatcher("student_update.jsp").forward(req, res);
        } else {
            // 学生が見つからない場合などのエラー処理（任意）
            req.getRequestDispatcher("error.jsp").forward(req, res);
        }
    }
}