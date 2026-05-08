NAMESPACE="training-ns"

while true
do
clear

echo "=========================================="
echo " Kubernetes Training Menu "
echo "=========================================="
echo "1. Create Namespace"
echo "2. Deploy NGINX"
echo "3. Deploy MySQL"
echo "4. View All Resources"
echo "5. View Pods"
echo "6. View Services"
echo "7. Describe Pod"
echo "8. View Logs"
echo "9. Scale Deployment"
echo "10. Delete Deployment"
echo "11. Open Pod Shell"
echo "12. Launch Test Client Pod"
echo "13. MySQL CRUD Test"

echo "=========================================="

read -p "Enter choice: " choice

case $choice in
1)
    kubectl create namespace $NAMESPACE
    read -p "Press enter to continue..."
    ;;

2)
    kubectl apply -f nginx.yaml
    read -p "Press enter to continue..."
    ;;

3)
    kubectl apply -f mysql.yaml
    read -p "Press enter to continue..."
    ;;

4)
    kubectl get all -n $NAMESPACE
    read -p "Press enter to continue..."
    ;;

5)
    kubectl get pods -n $NAMESPACE -o wide
    read -p "Press enter to continue..."
    ;;

6)
    kubectl get svc -n $NAMESPACE
    read -p "Press enter to continue..."
    ;;

7)
    kubectl get pods -n $NAMESPACE

    read -p "Enter pod name: " podname

    kubectl describe pod $podname -n $NAMESPACE

    read -p "Press enter to continue..."
    ;;

8)
    kubectl get pods -n $NAMESPACE

    read -p "Enter pod name: " podname

    kubectl logs $podname -n $NAMESPACE

    read -p "Press enter to continue..."
    ;;

9)
    kubectl get deploy -n $NAMESPACE

    read -p "Enter deployment name: " deployname
    read -p "Enter replica count: " replicas

    kubectl scale deployment $deployname --replicas=$replicas -n $NAMESPACE

    read -p "Press enter to continue..."
    ;;

10)
    kubectl get deploy -n $NAMESPACE

    read -p "Enter deployment name: " deployname

    kubectl delete deployment $deployname -n $NAMESPACE

    read -p "Press enter to continue..."
    ;;

11)
    kubectl get pods -n $NAMESPACE

    read -p "Enter pod name: " podname

    kubectl exec -it $podname -n $NAMESPACE -- /bin/bash || \
    kubectl exec -it $podname -n $NAMESPACE -- /bin/sh

    read -p "Press enter to continue..."
    ;;

12)
    kubectl apply -f test-client.yaml

    echo "Test client launched."

    read -p "Press enter to continue..."
    ;;
13)
while true
do

    echo "Getting MySQL Pod..."

    MYSQL_POD=$(kubectl get pods -n $NAMESPACE \
    -l app=mysql \
    -o jsonpath="{.items[0].metadata.name}")

    echo "MySQL Pod: $MYSQL_POD"

    echo ""
    echo "1. Create Database"
    echo "2. Create Table"
    echo "3. Insert Data"
    echo "4. Read Data"
    echo "5. Update Data"
    echo "6. Delete Data"
    echo "7. exit mysql menu"


    read -p "Select operation: " crud

    case $crud in

    1)
        kubectl exec -it $MYSQL_POD -n $NAMESPACE -- \
        mysql -uroot -proot123 \
        -e "CREATE DATABASE trainingdb;"

        ;;

    2)
        kubectl exec -it $MYSQL_POD -n $NAMESPACE -- \
        mysql -uroot -proot123 trainingdb \
        -e "CREATE TABLE students(id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(50), marks INT);"

        ;;

    3)
        kubectl exec -it $MYSQL_POD -n $NAMESPACE -- \
        mysql -uroot -proot123 trainingdb \
        -e "INSERT INTO students(name,marks) VALUES('Sanjeev',90),('Rahul',85);"

        ;;

    4)
        kubectl exec -it $MYSQL_POD -n $NAMESPACE -- \
        mysql -uroot -proot123 trainingdb \
        -e "SELECT * FROM students;"

        ;;

    5)
        kubectl exec -it $MYSQL_POD -n $NAMESPACE -- \
        mysql -uroot -proot123 trainingdb \
        -e "UPDATE students SET marks=95 WHERE name='Sanjeev';"

        ;;

    6)
        kubectl exec -it $MYSQL_POD -n $NAMESPACE -- \
        mysql -uroot -proot123 trainingdb \
        -e "DELETE FROM students WHERE name='Rahul';"

        ;;
        7) echo "exiting mysql menu"
        break
        ;;

    esac
    done

    read -p "Press enter to continue..."
    ;;






esac


done

