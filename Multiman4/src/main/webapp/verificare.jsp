<%@ page import="multiman.*" %>
<%@ page session="true" %>
<%
    String username = request.getParameter("username");
    String parola = request.getParameter("parola");

    ContDatabaseHelper contDB = new ContDatabaseHelper();

    try {
        Cont cont = contDB.getCont(username, parola);

        if (cont != null) {
            session.setAttribute("cont", cont);
			Mester mester = new Mester();
			Client client = new Client();
            boolean esteMester = contDB.esteMester(cont.getIdCont());
            if (esteMester) {
                mester = contDB.getMesterById(cont.getIdCont()); // o metodă pe care trebuie să o faci, care returnează un obiect Mester
                session.setAttribute("mester", mester);
                session.setAttribute("tipCont", "mester");
            } else if(contDB.esteClient(cont.getIdCont())) {
                client = contDB.getClientById(cont.getIdCont()); // similar, returnează Client
                session.setAttribute("client", client);
                session.setAttribute("tipCont", "client");
            }else if (contDB.esteAdmin(cont.getIdCont()))
            {
            	Admin admin =  contDB.getAdminById(cont.getIdCont());
                session.setAttribute("admin", admin);
                session.setAttribute("tipCont", "admin");
            }
          

            response.sendRedirect("index.jsp");
        } else {
            session.setAttribute("loginError", "Username sau parola incorecte!");
            response.sendRedirect("login.jsp");
        }
    } catch (Exception e) {
        // Prindem toate erorile (SQL, hashing, etc)
        session.setAttribute("loginError", "A apărut o eroare, te rugăm să încerci din nou.");
        response.sendRedirect("login.jsp");
    }
%>
