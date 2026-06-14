say yes
 
Paathutiya adha
 
enna sonaahru
 
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-netflix-eureka-client</artifactId>
</dependency>
 
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-gateway</artifactId>
</dependency>
 
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-openfeign</artifactId>
</dependency>
 
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-circuitbreaker-resilience4j</artifactId>
</dependency>
 
import './App.css';
import Portal1 from './portal-1';
import PortalExample from './PortalExample';
import Block from './block';
import React, { Suspense, lazy } from 'react';
import Parent from './Parent';
import Child from './Child';
 
const ImageGallery = lazy(() => import('./ImageGallery'));
 
const Loading = () => <div>Please wait, images are loading</div>;
 
function App() {
  return (
    <div className="App">
      <div className='container'>
 
        <h2 data-testid="home-content">Welcome to Great Learning</h2>
 
        <Portal1 />
        <PortalExample />
 
        <Block name="User" count={39} />
        <Block name="Tasks" count={60} />
        <Block name="Completed" count={50} />
 
        <Suspense fallback={<Loading />}>
          <ImageGallery />
        </Suspense>
 
        <Parent>
          <Child />
        </Parent>
 
      </div>
    </div>
  );
}
 
export default App;
 
import { fireEvent, getByTestId, render, screen  } from '@testing-library/react';
import App from './App';
import React, { Suspense, lazy } from 'react';
import ReactDOM from 'react-dom';
import Portal1 from './portal-1';
 
// Mock createPortal function
jest.mock('react-dom', () => ({
  ...jest.requireActual('react-dom'),
  createPortal: (node, container) => {
    return node; // Return the node as-is for testing
  },
}));
 
 
test('check error boundary', () => {
  render(<App/>);
  const addBtn = screen.getByTestId("counterPlus");
  fireEvent.click(addBtn);
  fireEvent.click(addBtn);
  fireEvent.click(addBtn);
 
  const parentError = screen.getByTestId("parent-error");
  expect(parentError.innerHTML).toBe('An Error Has Occurred');
 
});
 
test('check blocks', () => {
  render(<App/>);
  const user = screen.getByText("User");
  const task = screen.getByText("Tasks");
  const completed = screen.getByText("Completed");
 
  expect(user).toBeInTheDocument();
  expect(task).toBeInTheDocument();
  expect(completed).toBeInTheDocument();
 
});
 
test('check error boundary', () => {
  render(<App/>);
  const btn = screen.getByTestId("open-portal");
  fireEvent.click(btn);
 
  const popup = screen.getByText("I'm a modal dialog");
  expect(popup).toBeInTheDocument();
 
});
 
import React, { PureComponent } from "react";
 
class Block extends PureComponent {
  render() {
    const { name, count } = this.props;
    return (
      <div>
        <h3>{name}</h3>
        <p>{count}</p>
      </div>
    );
  }
}
 
export default Block;
 
import React from "react";
 
class Child extends React.Component {
  constructor(props) {
    super(props);
    this.state = { count: 0 };
  }
 
  handleClick = () => {
    this.setState(
      (prev) => ({ count: prev.count + 1 }),
      () => {
        if (this.state.count >= 3) {
          throw new Error("Child Error");
        }
      }
    );
  };
 
  render() {
    return (
      <button data-testid="counterPlus" onClick={this.handleClick}>
        Click Me
      </button>
    );
  }
}
 
export default Child;
 
import React from "react";
 
const ImageGallery = () => {
  return (
    <div>
      <img src="https://picsum.photos/200?1" alt="img1" />
      <img src="https://picsum.photos/200?2" alt="img2" />
      <img src="https://picsum.photos/200?3" alt="img3" />
      <img src="https://picsum.photos/200?4" alt="img4" />
      <img src="https://picsum.photos/200?5" alt="img5" />
      <img src="https://picsum.photos/200?6" alt="img6" />
    </div>
  );
};
 
export default ImageGallery;
 
export default function ModalContent({ close }) {
  return (
    <div>
      <p>I'm a modal dialog</p>
      <button onClick={close}>close me</button>
    </div>
  );
}
 
import React from "react";
 
class Parent extends React.Component {
  constructor(props) {
    super(props);
    this.state = { hasError: false };
  }
 
  componentDidCatch(error) {
    console.log(error.message);
    this.setState({ hasError: true });
  }
 
  render() {
    if (this.state.hasError) {
      return (
        <h2 data-testid="parent-error">An Error Has Occurred</h2>
      );
    }
    return <>{this.props.children}</>;
  }
}
 
export default Parent;
 
import React from "react";
import ReactDOM from "react-dom";
 
function Portal1() {
  return ReactDOM.createPortal(
    <h1>I am a portal component</h1>,
    document.getElementById("root-portal")
  );
}
 
export default Portal1;
 
import { useState } from "react";
import { createPortal } from "react-dom";
import ModalContent from "./ModalContent";
 
export default function PortalExample() {
  const [showModal, setShowModal] = useState(false);
 
  return (
    <>
      <button
        data-testid="open-portal"
        onClick={() => setShowModal(true)}
      >
        Show modal using a portal
      </button>
 
      {showModal &&
        createPortal(
          <ModalContent close={() => setShowModal(false)} />,
          document.body
        )}
    </>
  );
}
 
package com.wipro.contactmanagement;
 
public class Contact {
 
    private int id;
    private String name;
    private String phone;
 
    public Contact() {
    }
 
    public Contact(int id, String name, String phone) {
        this.id = id;
        this.name = name;
        this.phone = phone;
    }
 
    public int getId() {
        return id;
    }
 
    public void setId(int id) {
        this.id = id;
    }
 
    public String getName() {
        return name;
    }
 
    public void setName(String name) {
        this.name = name;
    }
 
    public String getPhone() {
        return phone;
    }
 
    public void setPhone(String phone) {
        this.phone = phone;
    }
}
 
package com.wipro.contact;
 
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
 
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
 
public class ContactServlet extends HttpServlet {
 
    private List<Contact> contactList = new ArrayList<>();
 
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
 
        request.setAttribute("contacts", contactList);
 
        RequestDispatcher rd =
                request.getRequestDispatcher("viewContacts.jsp");
 
        rd.forward(request, response);
    }
 
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
 
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
 
        Contact contact = new Contact(name, email, phone);
 
        contactList.add(contact);
 
        response.sendRedirect("ContactServlet");
    }
}
 
<dependency>
            <groupId>javax.servlet</groupId>
            <artifactId>javax.servlet-api</artifactId>
            <version>4.0.1</version>
            <scope>provided</scope>
        </dependency>
 
<build>
        <finalName>Contact</finalName>
    </build>
 
<!DOCTYPE html>
<html>
<head>
    <title>Add Contact</title>
 
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
 
<body class="container mt-5">
 
    <h2 class="mb-4">Add Contact</h2>
 
    <form action="ContactServlet" method="post"
          class="card p-4 shadow">
 
        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text"
                   name="name"
                   class="form-control"
                   required>
        </div>
 
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email"
                   name="email"
                   class="form-control"
                   required>
        </div>
 
        <div class="mb-3">
            <label class="form-label">Phone</label>
            <input type="text"
                   name="phone"
                   class="form-control"
                   required>
        </div>
 
        <button type="submit"
                class="btn btn-primary">
            Add Contact
        </button>
 
    </form>
 
</body>
</html>
 
<?xml version="1.0" encoding="UTF-8"?>
 
<web-app xmlns="http://xmlns.jcp.org/xml/ns/javaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://xmlns.jcp.org/xml/ns/javaee
         http://xmlns.jcp.org/xml/ns/javaee/web-app_4_0.xsd"
         version="4.0">
 
    <servlet>
        <servlet-name>ContactServlet</servlet-name>
        <servlet-class>
            com.wipro.contactmanagement.ContactServlet
        </servlet-class>
    </servlet>
 
    <servlet-mapping>
        <servlet-name>ContactServlet</servlet-name>
        <url-pattern>/ContactServlet</url-pattern>
    </servlet-mapping>
 
</web-app>
Java EE: XML Schemas for Java EE Deployment Descriptors
 
<!DOCTYPE html>
<html>
<head>
    <title>Add Contact</title>
 
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
 
<body class="container mt-5">
 
    <h2 class="mb-4">Add Contact</h2>
 
    <form action="ContactServlet" method="post"
          class="card p-4 shadow">
 
        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text"
                   name="name"
                   class="form-control"
                   required>
        </div>
 
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email"
                   name="email"
                   class="form-control"
                   required>
        </div>
 
        <div class="mb-3">
            <label class="form-label">Phone</label>
            <input type="text"
                   name="phone"
                   class="form-control"
                   required>
        </div>
 
        <button type="submit"
                class="btn btn-primary">
            Add Contact
        </button>
 
    </form>
 
</body>
</html>
 